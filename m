From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: fix build
Date: Mon, 26 Mar 2018 15:17:22 +0000
Message-ID: <37872.c376203272@nixpkgs.nixlore.dev>
In-Reply-To: <37872@nixpkgs.nixlore.dev>
References: <37872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37872#issuecomment-376203272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37872&attempt_id=36146c6b-b61d-4cae-825e-6d0208d5f5f7)

Attempted: cloudfoundry-cli

Partial log (click to expand)
```
code.cloudfoundry.org/cli
installing
post-installation fixup
sed: couldn't open temporary file /bin/sedVjSR8C: Permission denied
shrinking RPATHs of ELF executables and libraries in /nix/store/25g31himm3pjj634rl1fqqpx61x3yls3-cloudfoundry-cli-6.32.0
shrinking /nix/store/25g31himm3pjj634rl1fqqpx61x3yls3-cloudfoundry-cli-6.32.0/bin/cf
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/25g31himm3pjj634rl1fqqpx61x3yls3-cloudfoundry-cli-6.32.0/bin
patching script interpreter paths in /nix/store/25g31himm3pjj634rl1fqqpx61x3yls3-cloudfoundry-cli-6.32.0
checking for references to /build in /nix/store/25g31himm3pjj634rl1fqqpx61x3yls3-cloudfoundry-cli-6.32.0...
```
