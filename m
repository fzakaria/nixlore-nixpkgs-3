From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lock screen does not work in Gnome 3
Date: Sun, 26 Jul 2015 16:33:30 +0000
Message-ID: <9006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9006
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pressing Ctrl+L is supposed to lock the screen. But the screen is not locked, instead this message is written to the journal:

```
gnome-session[717]: (gnome-settings-daemon:734): media-keys-plugin-WARNING **: Couldn't lock screen: Cannot invoke method; proxy is for a well-known name without an owner and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
```

(For as long as I've been using Gnome 3 on NixOS, this has not been working.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9006
