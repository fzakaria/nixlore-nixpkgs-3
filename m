From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 1.0.4 -> 1.0.6
Date: Thu, 08 Mar 2018 16:16:05 +0000
Message-ID: <36535.c371536867@nixpkgs.nixlore.dev>
In-Reply-To: <36535@nixpkgs.nixlore.dev>
References: <36535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36535#issuecomment-371536867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36535&attempt_id=2e28c84b-d759-42ab-afd6-2df1bafe7353)

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/nif238xvwzv8gkk6iayglkfm632cdd6m-source
source root is source
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3j4qabiw6h4h6da35pq817vi38nd7m03-gibo-1.0.6/bin
patching script interpreter paths in /nix/store/3j4qabiw6h4h6da35pq817vi38nd7m03-gibo-1.0.6
/nix/store/3j4qabiw6h4h6da35pq817vi38nd7m03-gibo-1.0.6/bin/gibo: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/3j4qabiw6h4h6da35pq817vi38nd7m03-gibo-1.0.6
```
