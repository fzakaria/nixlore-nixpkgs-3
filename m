From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Thu, 03 Dec 2026 15:05:19 +0000
Message-ID: <555734.rc4786692030@nixpkgs.nixlore.dev>
In-Reply-To: <555734.rc4777995731@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev> <555734.rc4777995731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#discussion_r4786692030
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203150519.D7Z48g6gyHJ9MaU0xNi0x5J1aL-iyfLIkDgsY5LuuSk@z>

> diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
> @@ -337,18 +337,41 @@ let
>      };
>    };
>  
> +  tests-strictDeps = {
> +    testStrictDepsExplicitlyFalse = {

Lazy copy-paste on my end... https://github.com/NixOS/nixpkgs/commit/ed96bfd3070479f5cd8609b077d372fe25f3a88a changed the functionality of the original structuredAttrs version but didn't change the name, which it probably should have.
