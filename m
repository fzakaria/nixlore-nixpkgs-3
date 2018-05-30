From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.6 -> 4.9.7
Date: Wed, 30 May 2018 00:03:32 +0000
Message-ID: <41236.c392987728@nixpkgs.nixlore.dev>
In-Reply-To: <41236@nixpkgs.nixlore.dev>
References: <41236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41236#issuecomment-392987728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41236&attempt_id=603bd05e-a32e-46f7-aa43-c755546ec3cd)

Attempted: uftp

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpqxayp5dppajywhr97fzdgs2xm8anyf-uftp-4.9.7/bin
patching script interpreter paths in /nix/store/rpqxayp5dppajywhr97fzdgs2xm8anyf-uftp-4.9.7
checking for references to /build in /nix/store/rpqxayp5dppajywhr97fzdgs2xm8anyf-uftp-4.9.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/hxkwk9xrsmrpqpb4wazwxcbn49m6di4r-uftp-4.9.7-man
gzipping man pages under /nix/store/hxkwk9xrsmrpqpb4wazwxcbn49m6di4r-uftp-4.9.7-man/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hxkwk9xrsmrpqpb4wazwxcbn49m6di4r-uftp-4.9.7-man
checking for references to /build in /nix/store/hxkwk9xrsmrpqpb4wazwxcbn49m6di4r-uftp-4.9.7-man...
/nix/store/rpqxayp5dppajywhr97fzdgs2xm8anyf-uftp-4.9.7
```
