From: "amanjeev" <amanjeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsweeper: 0.6.0 -> 0.7.0
Date: Sat, 25 Apr 2020 19:56:36 +0000
Message-ID: <86014.r400426390@nixpkgs.nixlore.dev>
In-Reply-To: <86014@nixpkgs.nixlore.dev>
References: <86014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86014#pullrequestreview-400426390
X-GitHub-Login: amanjeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package build on nixos 20.03
- [x] executables tested on 20.03
- [x] all depending packages build

##### Comments

Followed https://hydra.nixos.org/build/117063139/download/1/nixpkgs/manual.html#chap-reviewing-contributions
```
$ awsweeper --help

Usage: awsweeper [options] <config.yaml>

Delete AWS resources via a yaml configuration.

Options:
  --profile                             Use a specific profile from your credential file

  --region                              The region to use. Overrides config/env settings

  --dry-run                             Don't delete anything, just show what would happen

  --debug                               Enable debug logging

  --force                               Start deleting without asking for confirmation

  --timeout                     Amount of time to wait for a delete of a resource to finish

  --output                              The type of output result (string, json or yaml) default: string
```

Reviewed-by: amanjeev <amanjeev@users.noreply.github.com>
