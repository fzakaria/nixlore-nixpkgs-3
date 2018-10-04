From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aubio: 0.4.6 -> 0.4.7
Date: Thu, 04 Oct 2018 04:59:53 +0000
Message-ID: <47844.c426885816@nixpkgs.nixlore.dev>
In-Reply-To: <47844@nixpkgs.nixlore.dev>
References: <47844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47844#issuecomment-426885816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47844&attempt_id=dd1d0fbf-cea8-49a2-994c-3d07f339831d)

Attempted: aubio

Partial log (click to expand)
```
shrinking /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/bin/aubiopitch
shrinking /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/bin/aubioonset
shrinking /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/bin/aubionotes
shrinking /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/bin/aubiomfcc
shrinking /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/lib/libaubio.so.5.3.7
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/lib  /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7/bin
patching script interpreter paths in /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7
checking for references to /build in /nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7...
/nix/store/amx8lkr11vwfc0fn8vr8rwgjjn50mjwb-aubio-0.4.7
```
