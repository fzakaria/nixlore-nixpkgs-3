From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 10.0.2 -> 10.1.1
Date: Fri, 03 Nov 2017 22:35:54 +0000
Message-ID: <31208.c341843795@nixpkgs.nixlore.dev>
In-Reply-To: <31208@nixpkgs.nixlore.dev>
References: <31208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31208#issuecomment-341843795
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afrepues 

```bash
λ nix-build ./nixos/tests/gitlab.nix
error: The option `services.gitlab.secrets.secret' is used but not defined.
(use ‘--show-trace’ to show detailed location information)
```

@globin It does not run at all for me, it is missing config.
