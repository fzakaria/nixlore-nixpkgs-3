From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Tue, 24 Feb 2015 10:03:26 +0000
Message-ID: <6539.c75729048@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-75729048
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're documenting current practice: the most prevalent form of date-based version in Nixpkgs at the moment is `YYYYMMDD` (i.e. no interpunction):

```
$ nix-env -qa | grep '201[0-9][0-9][0-9]' | wc -l
207

$ nix-env -qa | grep '201[0-9]-[0-9][0-9]' | wc -l
73

$ nix-env -qa | grep '201[0-9]\.[0-9][0-9]' | wc -l
22
```
