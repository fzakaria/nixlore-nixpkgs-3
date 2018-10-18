From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: 20161120 -> 20180125
Date: Thu, 18 Oct 2018 16:43:58 +0000
Message-ID: <48672.c431080444@nixpkgs.nixlore.dev>
In-Reply-To: <48672@nixpkgs.nixlore.dev>
References: <48672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48672#issuecomment-431080444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48672&attempt_id=b3bfa521-3e2c-48f4-a73c-68f912cc45e3)

Attempted: w3m

Partial log (click to expand)
```
shrinking /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mbookmark
shrinking /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mhelperpanel
shrinking /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/libexec/w3m/inflate
shrinking /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/bin/w3m
gzipping man pages under /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/libexec  /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/bin
patching script interpreter paths in /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125
/nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125/libexec/w3m/cgi-bin/w3mdict.cgi: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f666r26m3ihfak7jr9pa2zz3vm6qxspx-w3m-0.5.3+git20180125...
```
