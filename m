From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crystal: 0.24.2 -> 0.25.0
Date: Mon, 11 Jun 2018 12:33:06 +0000
Message-ID: <41834.c396227524@nixpkgs.nixlore.dev>
In-Reply-To: <41834@nixpkgs.nixlore.dev>
References: <41834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41834#issuecomment-396227524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41834&attempt_id=8c68c2bf-38e1-4fbc-b11c-c8e0490c008b)

Attempted: mint

Partial log (click to expand)
```
            ^~~~

in lib/baked_file_system/src/loader/loader.cr:31: undefined method 'stat' for File:Class

        io << "  size:            " << File.stat(path).size << ",\n"
                                            ^~~~


builder for '/nix/store/dhsjd0pfvdkrshhp1xcsj9nnipnfx2jj-mint-0.0.3.drv' failed with exit code 1
error: build of '/nix/store/dhsjd0pfvdkrshhp1xcsj9nnipnfx2jj-mint-0.0.3.drv' failed
```
