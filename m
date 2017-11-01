From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrace: mark as insecure
Date: Wed, 01 Nov 2017 03:46:58 +0000
Message-ID: <30988.c340970747@nixpkgs.nixlore.dev>
In-Reply-To: <30988@nixpkgs.nixlore.dev>
References: <30988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30988#issuecomment-340970747
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors out by default as expected:
```
error: Package ‘autotrace-0.31.1’ in /home/sam/nixpkgs/master/pkgs/applications/graphics/autotrace/default.nix:65 is marked as insecure, refusing to evaluate.


Known issues:

 - CVE-2017-9200
...
```
With insecure enabled for the package, builds fine. I'm merging. Thanks for the update!
