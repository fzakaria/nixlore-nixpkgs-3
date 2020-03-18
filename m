From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 7.1.0 -> 7.1.1
Date: Wed, 18 Mar 2020 23:12:02 +0000
Message-ID: <82843.r377299657@nixpkgs.nixlore.dev>
In-Reply-To: <82843@nixpkgs.nixlore.dev>
References: <82843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82843#pullrequestreview-377299657
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/82843
1 package built:
insomnia
```

unrelated to this bump PR, but there's 3 levels of wrapping:

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82843]$ ./results/insomnia/bin/
insomnia                    .insomnia-wrapped           .insomnia-wrapped_          ..insomnia-wrapped-wrapped
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
