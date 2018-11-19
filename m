From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-prompt: 0.11.2 -> 1.0.0
Date: Mon, 19 Nov 2018 14:28:17 +0000
Message-ID: <50728.c439910826@nixpkgs.nixlore.dev>
In-Reply-To: <50728@nixpkgs.nixlore.dev>
References: <50728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50728#issuecomment-439910826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50728&attempt_id=70e627c3-59c8-4655-8981-2b0995fce2ec)

Attempted: http-prompt

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0/lib  /nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0/bin
patching script interpreter paths in /nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0
checking for references to /build in /nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0...
wrapping `/nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0/bin/http-prompt'...
running install tests
/nix/store/pbh44d00l6if1ykbvjvzacgcm1bfsdlf-http-prompt-1.0.0
```
