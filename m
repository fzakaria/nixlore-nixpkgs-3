From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Add a better description to enable options.
Date: Mon, 23 Oct 2023 10:16:47 +0000
Message-ID: <9306.c1774870154@nixpkgs.nixlore.dev>
In-Reply-To: <9306@nixpkgs.nixlore.dev>
References: <9306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9306#issuecomment-1774870154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a [discussion](https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1773871052) related to this.
`mkEnableOption` doesn't really support such descriptions.

An interface like this would be helpful, as far as use of the library is concerned. Won't make descriptions magically appear, but could be a start.

> ```nix
> mkEnableOption { what = "the combobulation service"; description = "See <link>"; }
> ```
