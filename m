From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altcoins.bitcoin-unlimited: 1.0.2.0 - > 1.0.3.0
Date: Sat, 10 Mar 2018 02:29:04 +0000
Message-ID: <36715.c371995457@nixpkgs.nixlore.dev>
In-Reply-To: <36715@nixpkgs.nixlore.dev>
References: <36715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36715#issuecomment-371995457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36715&attempt_id=7f1c1db5-9592-4b89-8adf-f833067e1928)

Partial log (click to expand)
```
         case 'f':
         ^~~~
./tinyformat.h:802:21: warning: this statement may fall through [-Wimplicit-fallthrough=]
             out.setf(std::ios::uppercase);
             ~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
./tinyformat.h:803:9: note: here
         case 'g':
         ^~~~
building of ‘/nix/store/rmby4k2nz2yr50ay6j2hf558rwsnq57w-bitcoin-unlimited-1.0.3.0.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/rmby4k2nz2yr50ay6j2hf558rwsnq57w-bitcoin-unlimited-1.0.3.0.drv’ failed
```
