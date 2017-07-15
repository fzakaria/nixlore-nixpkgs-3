From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Sat, 15 Jul 2017 10:53:09 +0000
Message-ID: <27379.c315526432@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315526432
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would propose the following approach:

Leave the commits as they are, but keep them a more descriptive commit title like:

```
python.pkgs.$name: move to separate expression
```

You can probably also automated this (https://davidwalsh.name/update-git-commit-messages)
Then mark the pull request as non-WIP and wait for it to merge.

This is a tedious task, but unless we have to tools to automate moving out python expressions,
we need to ensure to not breaking something accidentally.
