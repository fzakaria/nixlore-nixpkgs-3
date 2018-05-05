From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity-ui: init at 0.1.1
Date: Sat, 05 May 2018 05:07:58 +0000
Message-ID: <39994.c386779923@nixpkgs.nixlore.dev>
In-Reply-To: <39994@nixpkgs.nixlore.dev>
References: <39994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39994#issuecomment-386779923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39994&attempt_id=29839f9c-87fe-4f6f-8ce4-3e1bc160fd74)

Attempted: parity-ui

Partial log (click to expand)
```
building '/nix/store/ryhxdxyjx504yaqrfrwmkd3hqaqh4kfi-parity-ui-0.1.1.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1
shrinking /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1/share/parity-ui/libffmpeg.so
shrinking /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1/share/parity-ui/libnode.so
shrinking /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1/share/parity-ui/parity-ui
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1
checking for references to /build in /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1...
file /nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1/share/parity-ui/parity-ui had a PT_GNU_STACK program header, converted
/nix/store/p3nagglgpm81gmsxy73n29a5b9wm60dl-parity-ui-0.1.1
```
