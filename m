From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.4.1 -> 4.4.2
Date: Fri, 24 Aug 2018 08:21:03 +0000
Message-ID: <45558.c415688811@nixpkgs.nixlore.dev>
In-Reply-To: <45558@nixpkgs.nixlore.dev>
References: <45558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45558#issuecomment-415688811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45558&attempt_id=23825215-67bc-4be9-87e7-c831ab5bb725)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/status.cgi
shrinking /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/statuswml.cgi
shrinking /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/avail.cgi
shrinking /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/histogram.cgi
shrinking /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/extinfo.cgi
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/bin  /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin
patching script interpreter paths in /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2
checking for references to /build in /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2...
moving /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/sbin/* to /nix/store/bs79mm5h9fpjlnfhlj614gy1d4781ykp-nagios-4.4.2/bin
```
