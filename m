From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamocil: init at 1.4.2
Date: Mon, 08 Oct 2018 18:38:23 +0000
Message-ID: <47494.c427938001@nixpkgs.nixlore.dev>
In-Reply-To: <47494@nixpkgs.nixlore.dev>
References: <47494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47494#issuecomment-427938001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47494&attempt_id=7a2b938d-91f0-471b-9b07-55eff38aa79e)

Attempted: teamocil

Partial log (click to expand)
```
Successfully installed teamocil-1.4.2
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j721r4m66cx9kh7ac19x4fsbr6bl113w-ruby2.5.1-teamocil-1.4.2
patching script interpreter paths in /nix/store/j721r4m66cx9kh7ac19x4fsbr6bl113w-ruby2.5.1-teamocil-1.4.2
/nix/store/j721r4m66cx9kh7ac19x4fsbr6bl113w-ruby2.5.1-teamocil-1.4.2/lib/ruby/gems/2.5.0/gems/teamocil-1.4.2/bin/teamocil: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/7zjkzc17n2r3jhdqjrqss10bbgwk67bf-ruby-2.5.1/bin/ruby"
checking for references to /build in /nix/store/j721r4m66cx9kh7ac19x4fsbr6bl113w-ruby2.5.1-teamocil-1.4.2...
building '/nix/store/0jxgl7bybm2avpasg0bgfrqlqyz47r43-teamocil-1.4.2.drv'...
created 9 symlinks in user environment
/nix/store/vc33kpp54dk1plwd8nj6v7gk5rcwghd9-teamocil-1.4.2
```
