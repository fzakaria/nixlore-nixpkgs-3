From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gconf: gtk should be an opt-in dependency
Date: Thu, 30 Apr 2015 20:39:54 +0000
Message-ID: <7652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7652
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk` should be an optional dependency of `gconf`. Furthermore, as it is rather heavy, I think it should be disabled by default. That's what other linux distributions are doing (e.g. [Archlinux package](https://www.archlinux.org/packages/extra/x86_64/gconf/) or [Debian one](https://packages.debian.org/sid/gconf2)).
I also stumbled into [that discussion](http://patchwork.openembedded.org/patch/37741/), that justifies this choice.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7652
base-commit: 33984cfeeea43a738ea0a09924d246edffdd8047
