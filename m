From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Fri, 16 Nov 2018 13:42:52 +0000
Message-ID: <35429.c439396443@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-439396443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35429&attempt_id=5802bd65-3647-45bb-9807-64e122f9884c)

Attempted: racket-minimal

The following builds were skipped because they don't evaluate on aarch64-linux: racket

Partial log (click to expand)
```


these paths will be fetched (6.37 MiB download, 31.09 MiB unpacked):
  /nix/store/3ipjzjm5hxk9h6sh5c791akpxcpw6gli-libtool-2.4.6
  /nix/store/a351yhxr4l2x3a45x2gflsj3dg2vqmcv-racket-minimal-7.1
  /nix/store/xxjz7zmn5jbvyp7rbcklgx10c23fbqf5-poppler-glib-0.67.0
copying path '/nix/store/3ipjzjm5hxk9h6sh5c791akpxcpw6gli-libtool-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/xxjz7zmn5jbvyp7rbcklgx10c23fbqf5-poppler-glib-0.67.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a351yhxr4l2x3a45x2gflsj3dg2vqmcv-racket-minimal-7.1' from 'https://cache.nixos.org'...
/nix/store/a351yhxr4l2x3a45x2gflsj3dg2vqmcv-racket-minimal-7.1
```
