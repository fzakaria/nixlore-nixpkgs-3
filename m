From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: fix build
Date: Mon, 26 Mar 2018 15:18:05 +0000
Message-ID: <37872.c376203546@nixpkgs.nixlore.dev>
In-Reply-To: <37872@nixpkgs.nixlore.dev>
References: <37872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37872#issuecomment-376203546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37872&attempt_id=0a2dc40e-253a-4d1f-9985-4ece3a0c2570)

Attempted: cloudfoundry-cli

Partial log (click to expand)
```
installing
post-installation fixup
sed: couldn't open temporary file /bin/sedlylIY4: Permission denied
shrinking RPATHs of ELF executables and libraries in /nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0
shrinking /nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0/bin/cf
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0/bin
patching script interpreter paths in /nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0
checking for references to /build in /nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0...
/nix/store/5m6zlw7j27z4zwd67nckq0y4g3fkjj4i-cloudfoundry-cli-6.32.0
```
