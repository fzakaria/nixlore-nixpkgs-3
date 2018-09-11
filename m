From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 21:29:20 +0000
Message-ID: <46362.c420432005@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420432005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=7f5dee7a-1498-48dc-afc7-976cbed9734f)

Attempted: fd

Partial log (click to expand)
```
test result: ok. 36 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
moving /nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0/man to /nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0/share/man
gzipping man pages under /nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0/bin
patching script interpreter paths in /nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0
/nix/store/vk31ac3j7in9dkyi0znzgjc9wgf30vsq-fd-7.1.0
```
