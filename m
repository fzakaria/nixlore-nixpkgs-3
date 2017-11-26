From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document how to allow port range in firewall
Date: Sun, 26 Nov 2017 00:01:23 +0000
Message-ID: <32055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32055
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works like this:

```
networking.firewall.allowedTCPPortRanges = [ { from = 4000; to = 4007; } ];
```
or `allowedUDPPortRanges` for UDP.

The information belongs here: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/firewall.xml

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32055
