From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sun, 10 Jun 2018 20:49:32 +0000
Message-ID: <33835.c396080853@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-396080853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=9a400f82-1328-49b8-8c0d-43c77027f5ac)

Attempted: maxscale

Partial log (click to expand)
```
shrinking /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/lib/maxscale/libcli.so.1.0.0
shrinking /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/lib/maxscale/libbinlogrouter.so.2.0.0
shrinking /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/lib/maxscale/libmaxscale-common.so.1.0.0
shrinking /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/lib/maxscale/libqc_dummy.so.1.0.0
shrinking /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/lib/maxscale/libqc_sqlite.so.1.0.0
gzipping man pages under /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/share/man/
patching script interpreter paths in /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17
/nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17/bin/create_grants: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17...
/nix/store/ni1jpxcvdzn36nmcchj7i4ns2251jpg2-maxscale-2.1.17
```
