From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_almanah:_0.12.4_=E2=86=92_0.13.0?=
Date: Wed, 23 Dec 2026 16:03:46 +0000
Message-ID: <606285.rc5035123058@nixpkgs.nixlore.dev>
In-Reply-To: <606285.rc5031596692@nixpkgs.nixlore.dev>
References: <606285@nixpkgs.nixlore.dev> <606285.rc5031596692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606285#discussion_r5035123058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix

Thanks. Adjusted.

- `gettext` builds `.mo` files (though it is propagated by some dependency too)
- `xmllint` is used for `xml-stripblanks` when building GResource
- `python3` and `evolution` are no longer used.
