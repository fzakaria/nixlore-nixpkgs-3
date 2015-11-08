From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add syndaemon configuration options
Date: Sun, 08 Nov 2015 16:29:34 +0000
Message-ID: <10889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10889
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command [`syndaemon`](http://linux.die.net/man/1/syndaemon) temporarily disables keyboard when you're typing, which prevents messing up with the text by relocating cursor and accidentally clicking things. E.g.:

```
syndaemon -i 4 -d -t -K
```

I propose a configuration option under `services.xserver.synaptics`, or maybe a separate one to configure `syndaemon` for NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10889
