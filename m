From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: patch binary to handle manual dependency on libcurl.so
Date: Tue, 27 Mar 2018 17:39:07 +0000
Message-ID: <37920.c376611665@nixpkgs.nixlore.dev>
In-Reply-To: <37920@nixpkgs.nixlore.dev>
References: <37920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37920#issuecomment-376611665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37920&attempt_id=99feb7af-6e9c-42b7-8f09-ebe5a398d71e)

Attempted: enlightenment

The following builds were skipped because they don't evaluate on x86_64-linux: efl, econnman, ephoto, rage, terminology

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 data/theme/default.edj '/nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1/share/econnman/theme'
wrapping `/nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1/bin/econnman-bin'...
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1/bin
patching script interpreter paths in /nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1
/nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1/bin/.econnman-bin-wrapped: interpreter directive changed from "/usr/bin/python" to "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/bin/python"
checking for references to /build in /nix/store/4q3aaxv7jzl8aw5pb4vybyxfz4rmv7cx-econnman-1.1...
```
