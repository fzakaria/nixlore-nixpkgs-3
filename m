From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sat, 07 Apr 2018 21:52:55 +0000
Message-ID: <38255.c379501854@nixpkgs.nixlore.dev>
In-Reply-To: <38255@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#issuecomment-379501854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38255&attempt_id=894210ad-a129-49f0-87b6-ec2dee22dac6)

Attempted: python2.pkgs.readlike, python3.pkgs.readlike, python3.pkgs.ReParser, hangups

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4/lib  /nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4/bin
patching script interpreter paths in /nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4
checking for references to /build in /nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4...
wrapping `/nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4/bin/hangups'...
running install tests
running check
/nix/store/6vxqa24d85skh0lzscixz65miaxnwv9r-python2.7-readlike-0.1.2
/nix/store/86kdrz90wiv1zbsb5pgl51dcbr219hsx-python3.6-readlike-0.1.2
/nix/store/ggvjnrb1r1jml0i10dqgr0x1i33gl21m-python3.6-ReParser-1.4.3
/nix/store/3jd18yhfrqma0vklm6kznr06b4qqid93-hangups-0.4.4
```
