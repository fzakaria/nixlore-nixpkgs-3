From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 11:28:02 +0000
Message-ID: <17680.c239423275@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239423275
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm thanks for clarification.

i tried to use go2nix but i think i use it wrong. a working example would be great in the readme.

```
nix-env -i go2nix -f ~/code/nixpkgs/
go get github.com/lucas-clemente/quic-go
cd go/src/github.com/lucas-clemente/
go2nix save --deps-file="deps.json"
2016/08/12 13:13:16 Cannot find repo root for /Users/davidak/go/src/github.com/lucas-clemente: Cannot detect VCS
```

i added it manually now.
