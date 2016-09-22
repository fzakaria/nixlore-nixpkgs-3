From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg1compat needs a meta description
Date: Thu, 22 Sep 2016 17:43:13 +0000
Message-ID: <18843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18843
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [meta](https://github.com/NixOS/nixpkgs/blob/f081a1aaf4ec30f953c8c68ce1be9f687179d4e5/pkgs/tools/security/gnupg/1compat.nix#L21-L23) info for gnupg1compat is pretty sparse; I can't tell what this package is for.

Well, I guess by reading the build script, I can tell.

I am confused about why the package name is "1compat", though. It seems like it ought to have "2" in the name, since what it does is set up the gpg command to point to version 2, and version 1 is not involved at all?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18843
