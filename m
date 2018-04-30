From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.9 -> 3.1.0
Date: Mon, 30 Apr 2018 22:12:26 +0000
Message-ID: <39761.c385544442@nixpkgs.nixlore.dev>
In-Reply-To: <39761@nixpkgs.nixlore.dev>
References: <39761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39761#issuecomment-385544442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39761&attempt_id=3b66ddb3-9140-49ca-8c23-bdf6e7c6c64b)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/ipmi_info: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/checksel: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/share/ipmiutil/evt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0...
moving /nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/sbin/* to /nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/bin
moving /nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/lib64/* to /nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0/lib
/nix/store/l8vh7pax6ba7jpw9vnrbfcinngly9093-ipmiutil-3.1.0
```
