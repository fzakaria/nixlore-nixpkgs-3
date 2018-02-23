From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Fri, 23 Feb 2018 17:44:48 +0000
Message-ID: <33620.c368084704@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368084704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=d65ea01b-f3b1-41e2-b637-f2b602a68eaa)

Partial log (click to expand)
```
shrinking /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/sbin/dhcrelay
shrinking /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/bin/omshell
gzipping man pages under /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/lib  /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/bin  /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/sbin 
patching script interpreter paths in /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6
/nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/7a4n7n43ncr78pqn9zm40z5zzfp4pg2b-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-dhcp-4.3.6.drv-0 in /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6...
moving /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/sbin/* to /nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6/bin
/nix/store/qkdh0zc1nrn9mzhxyh52jsg7yhml6jvx-dhcp-4.3.6
```
