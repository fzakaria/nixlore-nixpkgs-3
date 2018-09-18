From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxpki: fix build, use current python3Packages
Date: Tue, 18 Sep 2018 21:20:19 +0000
Message-ID: <46860.c422559669@nixpkgs.nixlore.dev>
In-Reply-To: <46860@nixpkgs.nixlore.dev>
References: <46860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46860#issuecomment-422559669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46860&attempt_id=104bb133-840e-4534-99f5-40c17a87f284)

Attempted: openxpki

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/l64wfkj2vdg4jhj2xnxig5giblkii2w0-perl5.28.0-Workflow-1.45
checking for references to /build in /nix/store/l64wfkj2vdg4jhj2xnxig5giblkii2w0-perl5.28.0-Workflow-1.45...
shrinking RPATHs of ELF executables and libraries in /nix/store/n9nri92is3nhrjigsjnnmdqm6xzjs8ck-perl5.28.0-Workflow-1.45-devdoc
gzipping man pages under /nix/store/n9nri92is3nhrjigsjnnmdqm6xzjs8ck-perl5.28.0-Workflow-1.45-devdoc/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n9nri92is3nhrjigsjnnmdqm6xzjs8ck-perl5.28.0-Workflow-1.45-devdoc
checking for references to /build in /nix/store/n9nri92is3nhrjigsjnnmdqm6xzjs8ck-perl5.28.0-Workflow-1.45-devdoc...
building of '/nix/store/pkv7jq9rjq1wqi0s6fnknh2vg7bhqjn5-perl5.28.0-Sys-SigAction-0.23.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/l93r050qy4xs79cfl6a01ji8mph4xq8w-perl5.28.0-openxpki-git20150807.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l93r050qy4xs79cfl6a01ji8mph4xq8w-perl5.28.0-openxpki-git20150807.drv' failed
```
