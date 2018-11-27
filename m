From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scss_lint: init at 0.57.1
Date: Tue, 27 Nov 2018 09:14:55 +0000
Message-ID: <51103.c441983768@nixpkgs.nixlore.dev>
In-Reply-To: <51103@nixpkgs.nixlore.dev>
References: <51103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51103#issuecomment-441983768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51103&attempt_id=ade40953-5ec3-4860-8cfd-533f419f1a1e)

Attempted: scss_lint

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qjjypar9wixz25hbw0fmzly7ra3f3dxh-ruby2.5.3-scss_lint-0.57.1
patching script interpreter paths in /nix/store/qjjypar9wixz25hbw0fmzly7ra3f3dxh-ruby2.5.3-scss_lint-0.57.1
/nix/store/qjjypar9wixz25hbw0fmzly7ra3f3dxh-ruby2.5.3-scss_lint-0.57.1/lib/ruby/gems/2.5.0/gems/scss_lint-0.57.1/bin/scss-lint: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/caf5a0v9s94j17z3f8db6jjhysdpa0j8-ruby-2.5.3/bin/ruby"
checking for references to /build in /nix/store/qjjypar9wixz25hbw0fmzly7ra3f3dxh-ruby2.5.3-scss_lint-0.57.1...
building '/nix/store/d93f4qbj20syrbnlg8mjaavl0v1g5lsi-scss_lint-0.57.1.drv'...
created 32 symlinks in user environment
building '/nix/store/24gz4ayiv4p7c54fvl2fi6zszqck0wcx-scss_lint-0.57.1.drv'...
/nix/store/8n7b5rynfcmfz38d1xyzvgpz3cjhahs9-scss_lint-0.57.1
```
