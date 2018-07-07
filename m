From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-cli: init at 0.6.2
Date: Sat, 07 Jul 2018 10:08:21 +0000
Message-ID: <43138.c403204593@nixpkgs.nixlore.dev>
In-Reply-To: <43138@nixpkgs.nixlore.dev>
References: <43138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43138#issuecomment-403204593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43138&attempt_id=7ead4bca-4b7e-4cf0-860a-c853fc050a59)

Attempted: github-cli

Partial log (click to expand)
```
Successfully installed github_cli-0.6.2
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vwkrbq237zcm9na4rxnj14644xjssvzq-ruby2.4.4-github_cli-0.6.2
patching script interpreter paths in /nix/store/vwkrbq237zcm9na4rxnj14644xjssvzq-ruby2.4.4-github_cli-0.6.2
/nix/store/vwkrbq237zcm9na4rxnj14644xjssvzq-ruby2.4.4-github_cli-0.6.2/lib/ruby/gems/2.4.0/gems/github_cli-0.6.2/bin/gcli: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/ra2wzisr8lkvgkkvlx4sfrd0q9dqn9k5-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/vwkrbq237zcm9na4rxnj14644xjssvzq-ruby2.4.4-github_cli-0.6.2...
building '/nix/store/fc2sznkfndssj75fcy4qrpa9prasklds-github-cli-0.6.2.drv'...
created 52 symlinks in user environment
/nix/store/8nalay72s90jsybv2yl924yk2rq2s434-github-cli-0.6.2
```
