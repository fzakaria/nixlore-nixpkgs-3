From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: 0.4.2 -> zola: 0.5.0
Date: Sun, 18 Nov 2018 07:30:52 +0000
Message-ID: <50529.c439673514@nixpkgs.nixlore.dev>
In-Reply-To: <50529@nixpkgs.nixlore.dev>
References: <50529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50529#issuecomment-439673514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50529&attempt_id=2435c156-97f2-4817-84ff-6aaba5a5b541)

Attempted: zola

Partial log (click to expand)
```
test cmd::serve::tests::relative_path ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4dc6hqy97i7w5lp8bim1hr0ha54bsxp-zola-0.5.0/bin
patching script interpreter paths in /nix/store/j4dc6hqy97i7w5lp8bim1hr0ha54bsxp-zola-0.5.0
/nix/store/j4dc6hqy97i7w5lp8bim1hr0ha54bsxp-zola-0.5.0
```
