From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc,gcc8: {revert gcc to gcc7, mark gcc8 as broken} on Darwin
Date: Tue, 15 May 2018 14:25:55 +0000
Message-ID: <40519.c389186391@nixpkgs.nixlore.dev>
In-Reply-To: <40519@nixpkgs.nixlore.dev>
References: <40519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40519#issuecomment-389186391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40519&attempt_id=7d8df407-10a3-4af7-9db7-5c7bedf0014e)

Attempted: gcc, gcc8

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/m7024xz3nhany5kl1r8hn5f0lvg4nhww-gcc-8.1.0.drv
  /nix/store/d5bsa4a97fw298w33wbgma60fzpbc5rg-gcc-wrapper-8.1.0.drv
waiting for locks or build slots...
/nix/store/kipwb9z13wdkkd7p8d69ni2pqs5c27f3-gcc-wrapper-8.1.0
/nix/store/hpf6m0i97yarzzq8kysscjy65sb8dj1c-gcc-wrapper-8.1.0
```
