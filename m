From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Staging next
Date: Sat, 14 Dec 2019 19:06:53 +0000
Message-ID: <75452.rc357933047@nixpkgs.nixlore.dev>
In-Reply-To: <75452.patch.d5d8b3514d64@nixpkgs.nixlore.dev>
References: <75452@nixpkgs.nixlore.dev> <75452.patch.d5d8b3514d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75452#discussion_r357933047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
> @@ -76,8 +76,8 @@ stdenv.mkDerivation {
>    # later.
>    buildPhase = stdenv.lib.optionalString true ''

why? the predicate is literally true, just have the string
