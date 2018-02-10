From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.90 -> 4.90.1
Date: Sat, 10 Feb 2018 19:26:29 +0000
Message-ID: <34816.c364682600@nixpkgs.nixlore.dev>
In-Reply-To: <34816@nixpkgs.nixlore.dev>
References: <34816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34816#issuecomment-364682600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34816&attempt_id=f35f910c-df9f-4ffa-8fd7-55616305d14e)

Partial log (click to expand)
```
gzipping man pages under /nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/bin 
patching script interpreter paths in /nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1
/nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-exim-4.90.1.drv-0 in /nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1...
/nix/store/0dwjbbc1gj2l7mfkqh32wigrbsfqzc4d-exim-4.90.1
```
