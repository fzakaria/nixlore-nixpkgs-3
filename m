From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Wed, 27 Jun 2018 20:30:41 +0000
Message-ID: <42668.c400818787@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-400818787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42668&attempt_id=b02f84e2-8b9e-435e-918c-a03dba383bbd)

Attempted: feedgnuplot

Partial log (click to expand)
```
Moving /nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49/share/man/man3 to /nix/store/s81p9jbg1xd172z880zazxgxnkhmbzgg-perl-feedgnuplot-1.49-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49/share/man': Directory not empty
gzipping man pages under /nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49/lib  /nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49
gzipping man pages under /nix/store/s81p9jbg1xd172z880zazxgxnkhmbzgg-perl-feedgnuplot-1.49-devdoc/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/s81p9jbg1xd172z880zazxgxnkhmbzgg-perl-feedgnuplot-1.49-devdoc
/nix/store/llh4ksjb83zlvssq4pkrl8v8v3igq1br-perl-feedgnuplot-1.49
```
