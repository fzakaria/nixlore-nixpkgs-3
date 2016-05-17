From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: `enableExtensionPack = false` and it is still being downloaded
Date: Tue, 17 May 2016 06:53:10 +0000
Message-ID: <15509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15509
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See here: https://github.com/NixOS/nixpkgs/commit/4f5e4ad69c9a4dfb42ebe5ee42d13fa6b5312530#commitcomment-17500192

According to this: https://github.com/NixOS/nixpkgs/blob/4f5e4ad69c9a4dfb42ebe5ee42d13fa6b5312530/pkgs/applications/virtualization/virtualbox/default.nix#L169
it looks like this: https://github.com/NixOS/nixpkgs/blob/4f5e4ad69c9a4dfb42ebe5ee42d13fa6b5312530/pkgs/applications/virtualization/virtualbox/default.nix#L43
shouldn't be downloading the .iso anyway!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15509
