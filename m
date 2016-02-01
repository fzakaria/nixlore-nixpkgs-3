From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome mouse settings dont affect trackpad speed
Date: Mon, 01 Feb 2016 23:06:48 +0000
Message-ID: <12758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12758
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a thinkpad in gnome 3 and would like to see the Trackpad sensativity via's gnome's mouse settings. However the slider for mouse speed has no affect on my mouse.

I am able to adjust this in my config with something like:

```
services.xserver.synaptics.minSpeed = "2.5";
```

And a restart. Or I can set live in the terminal with 

```
synclient MinSpeed=2.5
```

So I clealy have the drivers working. Its just the gnome settings that are not adjusting it. No messages in dmesg or journalctl.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12758
