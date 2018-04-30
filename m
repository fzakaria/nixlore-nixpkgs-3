From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.9 -> 3.1.0
Date: Mon, 30 Apr 2018 22:14:25 +0000
Message-ID: <39761.c385544891@nixpkgs.nixlore.dev>
In-Reply-To: <39761@nixpkgs.nixlore.dev>
References: <39761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39761#issuecomment-385544891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39761&attempt_id=f442626d-0102-41bf-9b0e-4d0a6f1d0fc8)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmi_info: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmi_port: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmiutil_evt: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/evt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0...
moving /nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/sbin/* to /nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0/bin
/nix/store/lfy3jglbls7h4v3gjmyq1fvm8i47jff7-ipmiutil-3.1.0
```
