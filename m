From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boltztrap2: 19.1.1 -> 19.7.3
Date: Mon, 19 Aug 2019 17:36:34 +0000
Message-ID: <66035.rc315328620@nixpkgs.nixlore.dev>
In-Reply-To: <66035.rc315326575@nixpkgs.nixlore.dev>
References: <66035@nixpkgs.nixlore.dev> <66035.rc315326575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66035#discussion_r315328620
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
> @@ -14,16 +14,17 @@
> [...]
>      inherit pname version;
> -    sha256 = "81e8a5ef8240c6a2205463fa7bc643b8033125237927f5492dab0b5d1aadb35a";
> +    sha256 = "1hambr925ml2v2zcxnmnpi39395gl2928yac4p2kghk9xicymraw";
>    };
>  
> -  buildInputs = [ cython cmake ];
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ cython ];

you're right :)
