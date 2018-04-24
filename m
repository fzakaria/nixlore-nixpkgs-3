From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.7.0 -> 2.7.3
Date: Tue, 24 Apr 2018 23:00:04 +0000
Message-ID: <39444.c384106121@nixpkgs.nixlore.dev>
In-Reply-To: <39444@nixpkgs.nixlore.dev>
References: <39444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39444#issuecomment-384106121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39444&attempt_id=74233b9b-e1aa-4445-aea6-4fa73725486b)

Attempted: eccodes

Partial log (click to expand)
```
shrinking /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/bin/codes_count
shrinking /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/bin/codes_info
shrinking /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/lib/libeccodes_f90.so
shrinking /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/lib/libeccodes.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/lib  /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/bin
patching script interpreter paths in /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3
/nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3...
/nix/store/9pn2y8yiny2nh39b4jlp8m7dm9xzkrdk-eccodes-2.7.3
```
