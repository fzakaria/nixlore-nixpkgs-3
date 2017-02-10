From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .meld-wrapped 3.16.2 cannot store configuration
Date: Fri, 10 Feb 2017 13:32:04 +0000
Message-ID: <22626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22626
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ meld dira dirb
(.meld-wrapped:29126): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```
16.09.git.89c567c (Flounder)

Steps to reproduce: Go to preferences, and try to add another file filter. This will fail rendering the program useless.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22626
