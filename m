From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Mon, 26 Feb 2018 03:43:03 +0000
Message-ID: <33620.c368381806@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368381806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=f1099c35-19aa-49fc-99cb-c5880b7eccbb)

Partial log (click to expand)
```
shrinking /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/sbin/dhcrelay
shrinking /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/bin/omshell
gzipping man pages under /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/lib  /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/bin  /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/sbin 
patching script interpreter paths in /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6
/nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/sbin/.dhclient-script-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/7a4n7n43ncr78pqn9zm40z5zzfp4pg2b-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-dhcp-4.3.6.drv-0 in /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6...
moving /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/sbin/* to /nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6/bin
/nix/store/v6ks12w1cqs7yn1s4hfbdalbxpi89fn8-dhcp-4.3.6
```
