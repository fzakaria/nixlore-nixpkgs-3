From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Sat, 23 Dec 2017 04:41:30 +0000
Message-ID: <31507.c353706728@nixpkgs.nixlore.dev>
In-Reply-To: <31507@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#issuecomment-353706728
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure it’s a determinism problem? I just tried this and got the same error *with the same hash* as @jyp:

```
output path ‘/nix/store/bwpd405zwcq15zirf8khd6i6gv6lw4ha-tensorflow-build-1.4.0-deps’ has r:sha256 hash ‘10k7i61ya33dcy98i0s7r8f1d4s4rwjl5myfyiyr46skjpzydxdv’ when ‘0sq0a7vsajzqwxgg82xw1q74n7vdq37n9d5z7p0c8gzpmyw7mgc9’ was expected
```
