From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] altermime: fix build
Date: Mon, 19 Mar 2018 22:11:24 +0000
Message-ID: <37392.c374400079@nixpkgs.nixlore.dev>
In-Reply-To: <37392@nixpkgs.nixlore.dev>
References: <37392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37392#issuecomment-374400079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37392&attempt_id=a5b8e786-3c1b-4470-b035-6f39a9d6467d)

Attempted: altermime

Partial log (click to expand)
```
cp altermime /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11/bin
chmod a+rx /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11/bin/altermime
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11
shrinking /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11/bin/altermime
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11/bin
patching script interpreter paths in /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11
checking for references to /tmp/nix-build-altermime-0.3.11.drv-0 in /nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11...
/nix/store/k43jidkqj79sg8w9zvplfs4pvg2w1ycd-altermime-0.3.11
```
