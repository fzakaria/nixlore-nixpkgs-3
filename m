From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: set the right dir for TLS CA cert
Date: Sat, 08 Sep 2018 21:54:39 +0000
Message-ID: <46397.c419675362@nixpkgs.nixlore.dev>
In-Reply-To: <46397@nixpkgs.nixlore.dev>
References: <46397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46397#issuecomment-419675362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46397&attempt_id=fe76af15-a6ce-4317-a3cb-16cbf7d30d4a)

Attempted: strongswan

Partial log (click to expand)
```
these paths will be fetched (2.38 MiB download, 10.30 MiB unpacked):
  /nix/store/0ljcqnb2ds82h1523w13jdlw209arcrv-openssl-1.1.0i
  /nix/store/mm4p2b4yqcx1djkr924ciab2vhzihxri-ldns-1.7.0
  /nix/store/yyxiw815qbkrzss91dfnrb07mj017pvd-strongswan-5.6.3
copying path '/nix/store/0ljcqnb2ds82h1523w13jdlw209arcrv-openssl-1.1.0i' from 'https://cache.nixos.org'...
copying path '/nix/store/mm4p2b4yqcx1djkr924ciab2vhzihxri-ldns-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yyxiw815qbkrzss91dfnrb07mj017pvd-strongswan-5.6.3' from 'https://cache.nixos.org'...
/nix/store/yyxiw815qbkrzss91dfnrb07mj017pvd-strongswan-5.6.3
```
