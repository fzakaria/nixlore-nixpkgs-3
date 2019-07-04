From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-12_x: 12.5.0 -> 12.6.0
Date: Thu, 04 Jul 2019 08:10:20 +0000
Message-ID: <64253.c508385537@nixpkgs.nixlore.dev>
In-Reply-To: <64253@nixpkgs.nixlore.dev>
References: <64253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64253#issuecomment-508385537
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't build on Darwin: https://hydra.nixos.org/build/95717467
```
ld: library not found for -latomic
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
