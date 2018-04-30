From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: default to 4.06 on aarch64 (since 4.05 is broken there)
Date: Mon, 30 Apr 2018 06:57:58 +0000
Message-ID: <39706.c385324516@nixpkgs.nixlore.dev>
In-Reply-To: <39706@nixpkgs.nixlore.dev>
References: <39706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39706#issuecomment-385324516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39706&attempt_id=1b18e611-91d2-48e8-926d-90312a7908b1)

Attempted: ocaml

Partial log (click to expand)
```
these paths will be fetched (45.88 MiB download, 207.64 MiB unpacked):
  /nix/store/1916bk9yzdny1v2gqjw8acrm8j9hgp2x-ocaml-4.05.0
  /nix/store/7hc59m2qjmffk81lc5s431j5wcyli94l-x11env
copying path '/nix/store/7hc59m2qjmffk81lc5s431j5wcyli94l-x11env' from 'https://cache.nixos.org'...
copying path '/nix/store/1916bk9yzdny1v2gqjw8acrm8j9hgp2x-ocaml-4.05.0' from 'https://cache.nixos.org'...
/nix/store/1916bk9yzdny1v2gqjw8acrm8j9hgp2x-ocaml-4.05.0
```
