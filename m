From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsm: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 12:43:57 +0000
Message-ID: <595447.rc4811023904@nixpkgs.nixlore.dev>
In-Reply-To: <595447.patch.ac640aec40e3@nixpkgs.nixlore.dev>
References: <595447@nixpkgs.nixlore.dev> <595447.patch.ac640aec40e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595447#discussion_r4811023904
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205124357.-gciJT-jpTH50R0dQiYXK-bfFRJdMtiGXxbssGSVGio@z>

> diff --git a/pkgs/by-name/gs/gsm/package.nix b/pkgs/by-name/gs/gsm/package.nix

Can we use `"CC:=$(CC)"` directly in `makeFlags` instead?
Alternatively, at least use `makeFlags` here instead of `makeFlagsArray`.
