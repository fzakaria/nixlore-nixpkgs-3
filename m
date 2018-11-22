From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 20:00:08 +0000
Message-ID: <50835.c441112282@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441112282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=167b7f9b-36a2-4d1e-8893-768560cd7c84)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvlw6mhwx90sj8k430msqh6bwlakqhw9-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/xvlw6mhwx90sj8k430msqh6bwlakqhw9-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/xvlw6mhwx90sj8k430msqh6bwlakqhw9-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/18cn0j8cbw6m6lnkf7yyrn8gdczxq44l-direnv-2.17.0
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/18cn0j8cbw6m6lnkf7yyrn8gdczxq44l-direnv-2.17.0
checking for references to /build/ in /nix/store/18cn0j8cbw6m6lnkf7yyrn8gdczxq44l-direnv-2.17.0...
/nix/store/xvlw6mhwx90sj8k430msqh6bwlakqhw9-direnv-2.17.0-bin
```
