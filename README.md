# @meecode/capacitor-websocket

Basic, cross-platform native websocket implementation for Capacitor/Ionic.

> **Credits:** This package is a maintained fork of
> [`@miaz/capacitor-websocket`](https://github.com/mia-z/capacitor-websocket), originally created by
> **Ryan Cockram ([mia-z](https://github.com/mia-z))**. Thanks to Ryan for the original work, and to
> Martin Loeper ([nesto-software](https://github.com/nesto-software)) for his contributions.
> Updated for Capacitor 8 and maintained by [Meecode](https://meecode.at).

- iOS/Swift implementation uses [Starscream](https://github.com/daltoniam/Starscream)
- Android/Java uses [OkHttp](https://square.github.io/okhttp/) WebSockets
- Web implementation uses web native websockets

## Why use this plugin?

The browser `WebSocket` API works fine for many apps, but in more demanding Capacitor setups it falls short. This plugin
runs the socket in native code (Starscream on iOS, OkHttp on Android) instead of inside the webview:

- **Less webview overhead.** Connection handling, framing and I/O stay in native code, so they don't compete with your UI
  and JavaScript for the webview's resources. This matters when you keep several sockets open or handle a lot of traffic.
- **Native control over the connection.** You can send custom headers (for example for authentication) when connecting,
  which the browser API doesn't allow, and the socket doesn't depend on the webview's networking stack.
- **One API everywhere.** The same calls and events work on iOS, Android and web, so you can fall back to the browser
  implementation for web builds without changing your app code.

If the plain browser `WebSocket` meets your needs, you don't need this plugin.

## Install

```bash
npm install @meecode/capacitor-websocket
npx cap sync
```

See the [changelog](CHANGELOG.md) for release details.

## Usage 

Rather than overriding Capacitor's addListener and notifyListener under the hood, create specific event names to the source they're coming from, separated with a colon and then the event name itself. 

```typescript
type EventSourceNames = "chat" | "live";

addListener<EventSourceNames>("chat:message", ...);
addListener<EventSourceNames>("live:message", ...);
```

### Lifecycle and events

Call `build` once per socket, then (optionally) `applyListeners`, register your listeners, and `connect`. `connect` resolves
once the socket is open and rejects if the connection fails or takes longer than 5 seconds. A socket can be connected again
after `disconnect()` or after the server closed it; calling `build` again with the same name replaces (and closes) the old one.

All platforms emit the same events with the same payloads:

| Event (`<name>:…`) | Payload |
| ------------------ | ------- |
| `connected`        | `{ headers }` (always empty on web) |
| `message`          | `{ data }`; binary frames arrive base64 encoded as `{ data, binary: true }` |
| `disconnected`     | `{ closedByServer, serverCloseFrame, clientCloseFrame }`, frames formatted `"<code> <reason>"` |
| `statechange`      | `{ state }`: `CONNECTING`, `OPEN`, `CLOSING` or `CLOSED` |
| `closeframe`       | `{ frame }`, when the server closes the connection |
| `connecterror`     | `{ exception }`, when establishing the connection failed |
| `error`            | `{ cause }`, for errors after the connection was established |
| `senderror`        | `{ cause, frame }`, Android only: a message could not be queued |

`messageerror`, `textmessage` and `textmessageerror` are deprecated and no longer emitted. Custom headers passed to `build`
are ignored on web (browsers don't allow them), and only text can be sent.

## API

<docgen-index>

* [`connect(...)`](#connect)
* [`disconnect(...)`](#disconnect)
* [`send(...)`](#send)
* [`applyListeners(...)`](#applylisteners)
* [`build(...)`](#build)
* [`addListener(`${T}:message`, ...)`](#addlistenertmessage-)
* [`addListener(`${T}:connected`, ...)`](#addlistenertconnected-)
* [`addListener(`${T}:disconnected`, ...)`](#addlistenertdisconnected-)
* [`addListener(`${T}:statechange`, ...)`](#addlistenertstatechange-)
* [`addListener(`${T}:closeframe`, ...)`](#addlistenertcloseframe-)
* [`addListener(`${T}:connecterror`, ...)`](#addlistenertconnecterror-)
* [`addListener(`${T}:error`, ...)`](#addlistenerterror-)
* [`addListener(`${T}:messageerror`, ...)`](#addlistenertmessageerror-)
* [`addListener(`${T}:senderror`, ...)`](#addlistenertsenderror-)
* [`addListener(`${T}:textmessageerror`, ...)`](#addlistenerttextmessageerror-)
* [`addListener(`${T}:textmessage`, ...)`](#addlistenerttextmessage-)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### connect(...)

```typescript
connect(options: ConnectOptions) => Promise<void>
```

| Param         | Type                                                |
| ------------- | --------------------------------------------------- |
| **`options`** | <code><a href="#optionsbase">OptionsBase</a></code> |

--------------------


### disconnect(...)

```typescript
disconnect(options: DisconnectOptions) => Promise<void>
```

| Param         | Type                                                |
| ------------- | --------------------------------------------------- |
| **`options`** | <code><a href="#optionsbase">OptionsBase</a></code> |

--------------------


### send(...)

```typescript
send(options: SendOptions) => Promise<void>
```

| Param         | Type                                                |
| ------------- | --------------------------------------------------- |
| **`options`** | <code><a href="#sendoptions">SendOptions</a></code> |

--------------------


### applyListeners(...)

```typescript
applyListeners(options: ApplyListenersOptions) => Promise<void>
```

| Param         | Type                                                |
| ------------- | --------------------------------------------------- |
| **`options`** | <code><a href="#optionsbase">OptionsBase</a></code> |

--------------------


### build(...)

```typescript
build(options: BuildOptions) => Promise<void>
```

| Param         | Type                                                  |
| ------------- | ----------------------------------------------------- |
| **`options`** | <code><a href="#buildoptions">BuildOptions</a></code> |

--------------------


### addListener(`${T}:message`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:message`, listenerFunc: (event: MessageEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                      |
| ------------------ | ------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:message`</code>                                               |
| **`listenerFunc`** | <code>(event: <a href="#messageevent">MessageEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:connected`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:connected`, listenerFunc: (event: ConnectedEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                          |
| ------------------ | ----------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:connected`</code>                                                 |
| **`listenerFunc`** | <code>(event: <a href="#connectedevent">ConnectedEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:disconnected`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:disconnected`, listenerFunc: (event: DisconnectedEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:disconnected`</code>                                                    |
| **`listenerFunc`** | <code>(event: <a href="#disconnectedevent">DisconnectedEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:statechange`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:statechange`, listenerFunc: (event: StateChangedEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:statechange`</code>                                                     |
| **`listenerFunc`** | <code>(event: <a href="#statechangedevent">StateChangedEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:closeframe`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:closeframe`, listenerFunc: (event: CloseFrameEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                            |
| ------------------ | ------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:closeframe`</code>                                                  |
| **`listenerFunc`** | <code>(event: <a href="#closeframeevent">CloseFrameEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:connecterror`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:connecterror`, listenerFunc: (event: ConnectErrorEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:connecterror`</code>                                                    |
| **`listenerFunc`** | <code>(event: <a href="#connecterrorevent">ConnectErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:error`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:error`, listenerFunc: (event: ErrorEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                  |
| ------------------ | --------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:error`</code>                                             |
| **`listenerFunc`** | <code>(event: <a href="#errorevent">ErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:messageerror`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:messageerror`, listenerFunc: (event: MessageErrorEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                |
| ------------------ | ----------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:messageerror`</code>                                                    |
| **`listenerFunc`** | <code>(event: <a href="#messageerrorevent">MessageErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:senderror`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:senderror`, listenerFunc: (event: SendErrorEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                          |
| ------------------ | ----------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:senderror`</code>                                                 |
| **`listenerFunc`** | <code>(event: <a href="#senderrorevent">SendErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:textmessageerror`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:textmessageerror`, listenerFunc: (event: TextMessageErrorEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                                        |
| ------------------ | ------------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:textmessageerror`</code>                                                        |
| **`listenerFunc`** | <code>(event: <a href="#textmessageerrorevent">TextMessageErrorEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener(`${T}:textmessage`, ...)

```typescript
addListener<T extends string>(eventName: `${T}:textmessage`, listenerFunc: (event: TextMessageEvent) => void) => Promise<PluginListenerHandle>
```

| Param              | Type                                                                              |
| ------------------ | --------------------------------------------------------------------------------- |
| **`eventName`**    | <code>`${T}:textmessage`</code>                                                   |
| **`listenerFunc`** | <code>(event: <a href="#textmessageevent">TextMessageEvent</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### Interfaces


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


### Type Aliases


#### ConnectOptions

<code><a href="#optionsbase">OptionsBase</a></code>


#### OptionsBase

<code>{ name: string, }</code>


#### DisconnectOptions

<code><a href="#optionsbase">OptionsBase</a></code>


#### SendOptions

<code><a href="#optionsbase">OptionsBase</a> & { data: string }</code>


#### ApplyListenersOptions

<code><a href="#optionsbase">OptionsBase</a></code>


#### BuildOptions

<code><a href="#optionsbase">OptionsBase</a> & { url: string, headers?: { [headerKey: string]: string, } }</code>


#### MessageEvent

<code>{ data: string, binary?: boolean }</code>


#### ConnectedEvent

<code>{ headers: { [x: string]: string[] } }</code>


#### DisconnectedEvent

<code>{ closedByServer: boolean, serverCloseFrame: string, clientCloseFrame: string }</code>


#### StateChangedEvent

<code>{ state: string }</code>


#### CloseFrameEvent

<code>{ frame: string }</code>


#### ConnectErrorEvent

<code>{ exception: string }</code>


#### ErrorEvent

<code>{ cause: string }</code>


#### MessageErrorEvent

<code>{ cause: string, frame: string }</code>


#### SendErrorEvent

<code>{ cause: string, frame: string }</code>


#### TextMessageErrorEvent

<code>{ data: string, cause: string }</code>


#### TextMessageEvent

<code>{ data: string }</code>

</docgen-api>

## Credits & License

Originally created by [Ryan Cockram (mia-z)](https://github.com/mia-z) as
[`@miaz/capacitor-websocket`](https://github.com/mia-z/capacitor-websocket). Contributions by
Martin Loeper. Maintained by Meecode. Released under the [MIT License](LICENSE) — the original
copyright notice is retained.
