From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csdp: fix darwin build
Date: Wed, 26 Apr 2017 07:39:25 +0000
Message-ID: <25217.c297270572@nixpkgs.nixlore.dev>
In-Reply-To: <25217@nixpkgs.nixlore.dev>
References: <25217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25217#issuecomment-297270572
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`csdp` builds but does not seem to run:

```
$ ./result/bin/csdp
dyld: Library not loaded: libblas.so.3.5.0
  Referenced from: $PWD/./result/bin/csdp
  Reason: image not found
[1]    99129 trace trap  ./result/bin/csdp
```
