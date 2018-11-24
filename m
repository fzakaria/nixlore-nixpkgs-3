From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xidlehook: 0.6.0 -> 0.6.1
Date: Sat, 24 Nov 2018 09:19:42 +0000
Message-ID: <50550.c441354456@nixpkgs.nixlore.dev>
In-Reply-To: <50550@nixpkgs.nixlore.dev>
References: <50550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50550#issuecomment-441354456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50550&attempt_id=2f706084-6655-4d92-8547-2f5b54bec440)

Attempted: xidlehook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1
shrinking /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1
shrinking /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1/bin/xidlehook
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1/bin
patching script interpreter paths in /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1
checking for references to /build in /nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1...
warning: working around a Linux kernel bug by creating a hole of 1822720 bytes in ‘/nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1/bin/xidlehook’
/nix/store/dr0h0ga7p8yq6g59c37isajsfxawxwvl-xidlehook-0.6.1
```
