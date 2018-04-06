From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-reporter: init at 2.0.1
Date: Fri, 06 Apr 2018 15:44:53 +0000
Message-ID: <38514.c379294015@nixpkgs.nixlore.dev>
In-Reply-To: <38514@nixpkgs.nixlore.dev>
References: <38514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38514#issuecomment-379294015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38514&attempt_id=c455a661-80a1-4528-9ea4-6bcf48c40a3e)

Attempted: grafana_reporter

Partial log (click to expand)
```
shrinking /nix/store/5qglx2skn890j8z2caxmzwkhrdlqnwhr-reporter-2.0.1-bin/bin/.grafana-reporter-wrapped
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qglx2skn890j8z2caxmzwkhrdlqnwhr-reporter-2.0.1-bin/bin
patching script interpreter paths in /nix/store/5qglx2skn890j8z2caxmzwkhrdlqnwhr-reporter-2.0.1-bin
checking for references to /build in /nix/store/5qglx2skn890j8z2caxmzwkhrdlqnwhr-reporter-2.0.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/7pzlmca91svr1hjqpbfrhi573jbbxs8s-reporter-2.0.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7pzlmca91svr1hjqpbfrhi573jbbxs8s-reporter-2.0.1
checking for references to /build in /nix/store/7pzlmca91svr1hjqpbfrhi573jbbxs8s-reporter-2.0.1...
/nix/store/5qglx2skn890j8z2caxmzwkhrdlqnwhr-reporter-2.0.1-bin
```
