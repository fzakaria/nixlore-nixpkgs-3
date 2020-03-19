From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: use installShellFiles
Date: Thu, 19 Mar 2020 03:07:24 +0000
Message-ID: <82908.r377393949@nixpkgs.nixlore.dev>
In-Reply-To: <82908@nixpkgs.nixlore.dev>
References: <82908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82908#pullrequestreview-377393949
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
$ tree  ./results/fd
./results/fd
├── bin
│   └── fd
└── share
    ├── bash-completion
    │   └── completions
    │       └── fd.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── fd.fish
    ├── man
    │   └── man1
    │       └── fd.1.gz
    └── zsh
        └── site-functions
            └── _fd
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/82908
1 package built:
fd
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
