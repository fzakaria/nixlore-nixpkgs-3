From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: 1.2 -> 1.3
Date: Mon, 19 Aug 2019 17:41:32 +0000
Message-ID: <66940.r276711711@nixpkgs.nixlore.dev>
In-Reply-To: <66940@nixpkgs.nixlore.dev>
References: <66940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66940#pullrequestreview-276711711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installs at a really weird path...

```
[nix-shell:~/.cache/nix-review/pr-66940]$ tree -L 2 ./results/libdeflate/
./results/libdeflate/
└── local
    ├── bin
    ├── include
    └── lib
```
