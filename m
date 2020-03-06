From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Hyper 3 does not run
Date: Fri, 06 Mar 2020 21:15:51 +0000
Message-ID: <81726.c595968534@nixpkgs.nixlore.dev>
In-Reply-To: <81726@nixpkgs.nixlore.dev>
References: <81726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81726#issuecomment-595968534
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a new version with new bugs, i suggest to close this.

btw, with this version i don't reproduce this error but
```
Disabling Chromium GPU blacklist
running in prod mode
electron will open file:///home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/app.asar/index.html
Setting Hyper as default client for ssh:// protocol
Checking for notification messages
Error: ioctl(2) failed.
    at UnixTerminal.resize (/home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/app.asar/node_modules/node-pty/lib/unixTerminal.js:213:13)
    at Session.resize (/home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/app.asar/session.js:163:18)
    at Server.Window.rpc.on (/home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/app.asar/ui/window.js:191:17)
    at Server.emit (events.js:182:13)
    at Server.ipcListener (/home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/app.asar/rpc.js:33:11)
    at EventEmitter.emit (events.js:182:13)
    at WebContents.<anonymous> (/home/genesis/.cache/appimage-run/34c6e1fa99d685872a80f705aaf6aa2a55c18779159343c6d712073cfeb43bec/squashfs-root/resources/electron.asar/browser/api/web-contents.js:285:13)
    at WebContents.emit (events.js:182:13)
No matching notification messages

```
