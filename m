From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fedora 20 support
Date: Sat, 26 Oct 2013 16:38:22 +0000
Message-ID: <1121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1121
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running nix on Fedora, but now the machine got updated to F20 (alpha ATM), and nothing is doable due to perl version mismatch:

```
Perl API version v5.16.0 of Nix::Store does not match v5.18.0 at /usr/share/perl5/XSLoader.pm line 92.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1121
