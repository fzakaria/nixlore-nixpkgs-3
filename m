From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Sun, 15 Dec 2019 15:53:59 +0000
Message-ID: <75539.rc357987754@nixpkgs.nixlore.dev>
In-Reply-To: <75539.patch.6d584c26143f@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev> <75539.patch.6d584c26143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#discussion_r357987754
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -441,4 +441,21 @@ runTests {
> [...]
> +           bar = 1;
> +
> +           baz = null;
> +
> +           qux = true;
> +
> +           v = true;
> +         };

This should also have list examples and a `false` value.
