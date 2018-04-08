From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: add ffmpeg to PATH
Date: Sun, 08 Apr 2018 14:50:22 +0000
Message-ID: <38614.c379556174@nixpkgs.nixlore.dev>
In-Reply-To: <38614@nixpkgs.nixlore.dev>
References: <38614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38614#issuecomment-379556174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38614&attempt_id=804a428c-71bc-4754-b520-0f8f7ef76e55)

Attempted: sigal

Partial log (click to expand)
```
Installing collected packages: sigal
Successfully installed sigal-1.4.0
/tmp/nix-build-sigal-1.4.0.drv-0/sigal-1.4.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0/lib  /nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0/bin
patching script interpreter paths in /nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0
checking for references to /tmp/nix-build-sigal-1.4.0.drv-0 in /nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0...
wrapping `/nix/store/dzwxmzdqfnasmd902v2diprhl7s60hdb-sigal-1.4.0/bin/sigal'...
```
