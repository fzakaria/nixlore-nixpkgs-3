From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.1 -> 3.1.2
Date: Wed, 08 Aug 2018 21:15:21 +0000
Message-ID: <44761.c411554880@nixpkgs.nixlore.dev>
In-Reply-To: <44761@nixpkgs.nixlore.dev>
References: <44761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44761#issuecomment-411554880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44761&attempt_id=8c8f48f9-c9a2-4a01-8055-686d799a75f1)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmi_info: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmi_port: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmiutil_evt: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmiutil_wdt: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/evt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2...
moving /nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/sbin/* to /nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2/bin
/nix/store/qxzwwih5888fx8416fnl2zjwbwpf3yj6-ipmiutil-3.1.2
```
