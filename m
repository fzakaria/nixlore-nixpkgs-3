From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 23:31:56 +0000
Message-ID: <43627.c405412241@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-405412241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43627&attempt_id=0837f198-f653-46f4-8edd-180e95d20e4b)

Attempted: libffi

Partial log (click to expand)
```
these paths will be fetched (0.02 MiB download, 0.04 MiB unpacked):
  /nix/store/9659ffz01appc8k4fw4bjdk4jckgl6bf-libffi-3.2.1
copying path '/nix/store/9659ffz01appc8k4fw4bjdk4jckgl6bf-libffi-3.2.1' from 'https://cache.nixos.org'...
/nix/store/9659ffz01appc8k4fw4bjdk4jckgl6bf-libffi-3.2.1
```
