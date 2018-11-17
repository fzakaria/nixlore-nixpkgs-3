From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Sat, 17 Nov 2018 14:17:25 +0000
Message-ID: <50496.c439620365@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#issuecomment-439620365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50496&attempt_id=09223dfd-e732-4d53-b06f-47fa50c59ccc)

Attempted: python36Packages.py3exiv2, gegl_0_4

Partial log (click to expand)
```
        BasicError(ErrorCode code, const A& arg1, const B& arg2);
        ^
/nix/store/w3qdzpipmm28s31raa3hcvqgxp1b5y00-exiv2-0.27-rc1-dev/include/exiv2/error.hpp:280:9: note: candidate constructor template not viable: requires 4 arguments, but 1 was provided
        BasicError(ErrorCode code, const A& arg1, const B& arg2, const C& arg3);
        ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
error: command 'clang++' failed with exit status 1
builder for '/nix/store/ywni4d4yyzh9gib97jq1pp4nl11am7kn-python3.6-py3exiv2-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/n36pagrmbf98m6m3753q2wn2hrr6slpk-gegl-0.4.12.drv', '/nix/store/ywni4d4yyzh9gib97jq1pp4nl11am7kn-python3.6-py3exiv2-0.4.0.drv' failed
```
