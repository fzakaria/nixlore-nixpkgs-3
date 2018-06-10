From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sun, 10 Jun 2018 19:05:30 +0000
Message-ID: <33835.c396073395@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-396073395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=26430dc7-993e-429e-a168-a1275e57f30b)

Attempted: maxscale

Partial log (click to expand)
```
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libtopfilter.so.1.0.1
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libMySQLBackendAuth.so.1.0.0
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libGSSAPIBackendAuth.so.1.0.0
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libluafilter.so.1.0.0
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libreadwritesplit.so.1.0.2
shrinking /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/lib/maxscale/libmasking.so.1.0.0
gzipping man pages under /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/share/man/
patching script interpreter paths in /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16
/nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16/bin/create_grants: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/imaxrz76alx3y8wd64q0pfxf9jja7xch-maxscale-2.1.16...
```
