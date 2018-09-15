From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] php: 5.6.37 -> 5.6.38, 7.0.31 -> 7.0.32
Date: Sat, 15 Sep 2018 21:21:35 +0000
Message-ID: <46717.c421636852@nixpkgs.nixlore.dev>
In-Reply-To: <46717@nixpkgs.nixlore.dev>
References: <46717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46717#issuecomment-421636852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46717&attempt_id=ef19c19b-af8f-4248-8286-d46454507001)

Attempted: php56, php70

Partial log (click to expand)
```
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/3xp2dmql3fkv0mkfssszxdaxkhzcwzjk-bash-4.4-p12/bin/sh"
moving /nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/sbin/* to /nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32/bin
strip is /nix/store/yjliwlfl3jlivmysq7372cxw4p42h92v-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wv57dg5aj70q1dfww0zghkzh2rj949lx-php-7.0.32-dev
/nix/store/mnskh9rwg50dakxjh8vb1aqfi7nyynb2-php-5.6.38
/nix/store/0l5c9flavkfdy0jx3kslnhy075kxzim5-php-7.0.32
```
