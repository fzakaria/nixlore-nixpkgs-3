From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: fix closure-compiler path
Date: Fri, 28 Apr 2017 17:29:14 +0000
Message-ID: <25291.c298058692@nixpkgs.nixlore.dev>
In-Reply-To: <25291@nixpkgs.nixlore.dev>
References: <25291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25291#issuecomment-298058692
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner it did fail with following message:
```
WARNING:root:Closure compiler (/nix/store/ad6nmxlfj1kgry1xra2xlj232lz6220g-closure-compiler-20170218/share/java/compiler.jar) does not exist, check the paths in
```
