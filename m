From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Staging next
Date: Sat, 14 Dec 2019 19:59:31 +0000
Message-ID: <75452.rc357935420@nixpkgs.nixlore.dev>
In-Reply-To: <75452.rc357933047@nixpkgs.nixlore.dev>
References: <75452@nixpkgs.nixlore.dev> <75452.rc357933047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75452#discussion_r357935420
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -76,8 +76,8 @@ stdenv.mkDerivation {
>    # later.
>    buildPhase = stdenv.lib.optionalString true ''

that was accidental, I initially wanted to make the workaround conditional for clang 7 but that's really hard to check while the stdenv is still bootstrapping.
