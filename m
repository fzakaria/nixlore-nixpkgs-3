From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-flip: 1.1.0.post1 -> 1.2.2
Date: Fri, 17 Jan 2020 00:03:05 +0000
Message-ID: <77788.c575404103@nixpkgs.nixlore.dev>
In-Reply-To: <77788@nixpkgs.nixlore.dev>
References: <77788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77788#issuecomment-575404103
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need to fix-up your fluidasserts package:

```
  ERROR: Could not find a version that satisfies the requirement cfn-flip==1.1.0.post1 (from fluidasserts==20.1.23042) (from versions: none)
  ERROR: No matching distribution found for cfn-flip==1.1.0.post1 (from fluidasserts==20.1.23042)
cannot build derivation '/nix/store/5yfh21n5hiz8zgq5bavpzpyrg4jhrn92-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/5yfh21n5hiz8zgq5bavpzpyrg4jhrn92-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77788
1 package failed to build:
fluidasserts

3 package built:
python27Packages.cfn-flip python37Packages.cfn-flip python38Packages.cfn-flip
```

you can just append the commit to this PR
