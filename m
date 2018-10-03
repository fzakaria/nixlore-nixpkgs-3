From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.2 -> 3.1.3
Date: Wed, 03 Oct 2018 15:30:10 +0000
Message-ID: <47771.c426681152@nixpkgs.nixlore.dev>
In-Reply-To: <47771@nixpkgs.nixlore.dev>
References: <47771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47771#issuecomment-426681152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47771&attempt_id=875cffe5-364e-49ad-be94-490a1fd1b3f1)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmi_info: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmi_port: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmiutil_evt: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/evt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3...
moving /nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/sbin/* to /nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3/bin
/nix/store/11z94my3zqj0lszp4m1wgsnd8i0dbv9s-ipmiutil-3.1.3
```
