From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Mon, 11 Jun 2018 22:51:35 +0000
Message-ID: <41863.c396411580@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396411580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41863&attempt_id=fbd217f1-1078-43ed-88f6-077012e097b8)

Attempted: sit

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0
shrinking /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0/bin/sit
shrinking /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0/bin/sit-web
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0/bin
patching script interpreter paths in /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0
checking for references to /build in /nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0...
/nix/store/ddzbh88xd2bg2nyaqv1nl5ipr83a16dm-sit-0.4.0
```
