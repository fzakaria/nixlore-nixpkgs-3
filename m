From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shutdown hangs forever
Date: Wed, 28 May 2014 02:02:25 +0000
Message-ID: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to reboot Nixos sometimes results in this message:

```
Sending SIGTERM to remaining processes...
```

And nothing happens.

It only sometimes happens. Doesn't happen all the time.

The command I ran was this:

```
nixos-install && reboot
```

I'm going to try something like this next:

```
nixos-install
sync && systemctl reboot
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2780
