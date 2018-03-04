From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 20:21:39 +0000
Message-ID: <36108.c370260589@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370260589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=c38e1ebf-3564-42a5-a222-b0450b11b0bf)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4/lib  /nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4/bin 
patching script interpreter paths in /nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-appdaemon-3.0.0b4.drv-0 in /nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4...
wrapping `/nix/store/7xdkq554pzdcl1gf02gzwirfcig2zr06-appdaemon-3.0.0b4/bin/appdaemon'...
```
