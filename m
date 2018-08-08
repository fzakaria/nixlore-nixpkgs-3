From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.1.1 -> 3.1.2
Date: Wed, 08 Aug 2018 21:05:21 +0000
Message-ID: <44761.c411552032@nixpkgs.nixlore.dev>
In-Reply-To: <44761@nixpkgs.nixlore.dev>
References: <44761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44761#issuecomment-411552032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44761&attempt_id=fd22b0c1-4948-4c73-908a-15ff8f728709)

Attempted: ipmiutil

Partial log (click to expand)
```
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/ipmiutil_evt: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/ipmi_if.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/checksel: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/ipmi_port: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/ipmiutil.pre: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/share/ipmiutil/ipmiutil_asy: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2...
moving /nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/sbin/* to /nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/bin
moving /nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/lib64/* to /nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2/lib
/nix/store/1y523p29m8gx3rf1jcxd69c0b0a33mmq-ipmiutil-3.1.2
```
