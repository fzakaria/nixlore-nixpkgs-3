From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staruml: fix download URL
Date: Mon, 15 Oct 2018 08:40:16 +0000
Message-ID: <48451.c429757321@nixpkgs.nixlore.dev>
In-Reply-To: <48451@nixpkgs.nixlore.dev>
References: <48451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48451#issuecomment-429757321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48451&attempt_id=0a1e67cb-46fc-40bb-8622-e51ee78c0c7a)

Attempted: staruml.src

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/y94dkxhzv01r0ba3dvzfbwmhbf3kw4i3-StarUML-v2.8.1-64-bit.deb.drv
building '/nix/store/y94dkxhzv01r0ba3dvzfbwmhbf3kw4i3-StarUML-v2.8.1-64-bit.deb.drv'...

trying https://s3.amazonaws.com/staruml-bucket/releases-v2/StarUML-v2.8.1-64-bit.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 41.5M  100 41.5M    0     0  2903k      0  0:00:14  0:00:14 --:--:-- 7118k
/nix/store/hgfsgcjzsagi3dwki1h9aapwzbfgdf2x-StarUML-v2.8.1-64-bit.deb
```
