From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Wed, 08 Apr 2020 17:45:24 +0000
Message-ID: <82949.r390195224@nixpkgs.nixlore.dev>
In-Reply-To: <82949@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#pullrequestreview-390195224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
shows usage

```
https://github.com/NixOS/nixpkgs/pull/82949
1 package built:
page
```
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82949]$ tree ./results/page
./results/page
├── bin
│   └── page
└── share
    ├── bash-completion
    │   └── completions
    │       └── page.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── page.fish
    └── zsh
        └── site-functions
            └── _page

8 directories, 4 files
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
