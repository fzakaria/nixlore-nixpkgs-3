From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Thu, 01 Nov 2018 18:55:24 +0000
Message-ID: <49080.c435147775@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-435147775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=cf485d03-d7de-4b4a-85e4-93e877a4a627)

Attempted: hybridreverb2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1
shrinking /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/lib/vst/HybridReverb2_VST2.so
shrinking /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/lib/lv2/HybridReverb2.lv2/HybridReverb2_LV2.so
shrinking /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/bin/HybridReverb2
gzipping man pages under /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/lib  /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1/bin
patching script interpreter paths in /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1
checking for references to /build in /nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1...
/nix/store/2pki6i66qnyv0fivmc7jz0g66ymkhm05-HybridReverb2-2.1.1
```
