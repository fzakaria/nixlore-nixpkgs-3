From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.0.2 -> 8.1.0
Date: Wed, 27 Jun 2018 23:33:43 +0000
Message-ID: <42684.c400862901@nixpkgs.nixlore.dev>
In-Reply-To: <42684@nixpkgs.nixlore.dev>
References: <42684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42684#issuecomment-400862901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42684&attempt_id=9a95548b-7bb0-483a-8c24-710f8e22dd17)

Attempted: qpdf

Partial log (click to expand)
```
if [ -f doc/qpdf-manual.pdf ]; then \
        cp doc/qpdf-manual.pdf /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0/share/doc/qpdf; \
fi
cp doc/*.1 /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0/lib  /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0/bin
patching script interpreter paths in /nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0
/nix/store/nx858lyh7hwr976akf62mz7g02yqm6j4-qpdf-8.1.0
```
