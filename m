From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-client: 6.2.4 -> 6.2.5
Date: Thu, 20 Sep 2018 10:31:40 +0000
Message-ID: <46950.c423132525@nixpkgs.nixlore.dev>
In-Reply-To: <46950@nixpkgs.nixlore.dev>
References: <46950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46950#issuecomment-423132525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46950&attempt_id=121905f8-f501-4a57-9242-4a728453855f)

Attempted: seafile-client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5
shrinking /nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5/bin/.seafile-applet-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5/bin
patching script interpreter paths in /nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5
checking for references to /build in /nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5...
postPatchMkspecs
postPatchMkspecs
/nix/store/ll0cib5lawjmxqz1fhxg3n7fai2v2rqw-seafile-client-6.2.5
```
