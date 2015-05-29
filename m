From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba and it's dependencies
Date: Fri, 29 May 2015 20:48:08 +0000
Message-ID: <8067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8067
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we have `ceph`, `openldap`, `cups` etc. enabled by default in `samba4`?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L8975
That makes a big overhead on desktop systems, where ceph and openldap are not needed in general.
I think it's better to disable them from current `samba4` pkg. And make smth like `samba_full` instead of `samba_light`.
cc @wkennington @rickynils @vcunat @edolstra @oxij @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8067
