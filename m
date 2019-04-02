From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 4.0.0 -> 4.0.1
Date: Tue, 02 Apr 2019 13:41:22 +0000
Message-ID: <58757.c479000655@nixpkgs.nixlore.dev>
In-Reply-To: <58757@nixpkgs.nixlore.dev>
References: <58757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58757#issuecomment-479000655
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`mpi4py` fails again due to outdated symbols.~~
`openmpi` now fails on darwin:
```
server/pmix_server_ops.c:3432:19: error: use of undeclared identifier 'CLOCK_MONOTONIC'
    clock_gettime(CLOCK_MONOTONIC, &tp);
```
