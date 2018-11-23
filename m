From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc5 -> 1.0.0-rc6
Date: Fri, 23 Nov 2018 11:07:23 +0000
Message-ID: <50942.c441213316@nixpkgs.nixlore.dev>
In-Reply-To: <50942@nixpkgs.nixlore.dev>
References: <50942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50942#issuecomment-441213316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50942&attempt_id=42837a54-3501-4370-a566-dfa4c512a7aa)

Attempted: runc

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bg43pc0kxpcymndmdak2xp8pjw9ccs46-runc-1.0.0-rc6/bin
patching script interpreter paths in /nix/store/bg43pc0kxpcymndmdak2xp8pjw9ccs46-runc-1.0.0-rc6
checking for references to /build in /nix/store/bg43pc0kxpcymndmdak2xp8pjw9ccs46-runc-1.0.0-rc6...
shrinking RPATHs of ELF executables and libraries in /nix/store/7ida18pv7vsa1c457fzaaw1nyqg3wl4w-runc-1.0.0-rc6-man
gzipping man pages under /nix/store/7ida18pv7vsa1c457fzaaw1nyqg3wl4w-runc-1.0.0-rc6-man/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7ida18pv7vsa1c457fzaaw1nyqg3wl4w-runc-1.0.0-rc6-man
checking for references to /build in /nix/store/7ida18pv7vsa1c457fzaaw1nyqg3wl4w-runc-1.0.0-rc6-man...
/nix/store/bg43pc0kxpcymndmdak2xp8pjw9ccs46-runc-1.0.0-rc6
```
