From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Fri, 18 May 2018 19:54:40 +0000
Message-ID: <40738.c390315150@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738#issuecomment-390315150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40738&attempt_id=1885cc21-5d93-4013-92f5-9c618d75463e)

Attempted: rabbitmq_server

Partial log (click to expand)
```
these paths will be fetched (47.39 MiB download, 266.89 MiB unpacked):
  /nix/store/k1r5nkv5yysfv9wfxyfnx8imhj4ry4zz-rabbitmq-server-3.6.15
  /nix/store/mhglf5gvl0c2i0s5i6k5gqnrwvikzgml-erlang-19.3.6.6
  /nix/store/wbbpha8d9bgbpccikl748f9qx2rv22gf-getconf
copying path '/nix/store/mhglf5gvl0c2i0s5i6k5gqnrwvikzgml-erlang-19.3.6.6' from 'https://cache.nixos.org'...
copying path '/nix/store/wbbpha8d9bgbpccikl748f9qx2rv22gf-getconf' from 'https://cache.nixos.org'...
copying path '/nix/store/k1r5nkv5yysfv9wfxyfnx8imhj4ry4zz-rabbitmq-server-3.6.15' from 'https://cache.nixos.org'...
/nix/store/k1r5nkv5yysfv9wfxyfnx8imhj4ry4zz-rabbitmq-server-3.6.15
```
