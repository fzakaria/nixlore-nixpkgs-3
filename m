From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-ui: fix build
Date: Thu, 31 May 2018 07:34:09 +0000
Message-ID: <41268.c393437750@nixpkgs.nixlore.dev>
In-Reply-To: <41268@nixpkgs.nixlore.dev>
References: <41268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41268#issuecomment-393437750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41268&attempt_id=3ccc8470-ccc4-4763-907d-c5cd8299891f)

Attempted: consul-ui

Partial log (click to expand)
```
  adding: static/mstile-150x150.png (deflated 0%)
  adding: static/mstile-310x150.png (deflated 0%)
  adding: static/mstile-310x310.png (deflated 0%)
  adding: static/mstile-70x70.png (deflated 0%)
  adding: static/safari-pinned-tab.svg (deflated 52%)
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5xhldkd5862y83s8miv3f71z24b0lsfg-consul-ui-0.9.3
/nix/store/5xhldkd5862y83s8miv3f71z24b0lsfg-consul-ui-0.9.3
```
