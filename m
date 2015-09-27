From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sun, 27 Sep 2015 10:55:53 +0000
Message-ID: <7771.c143543158@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-143543158
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, some bugs are fixed, but maybe someone can help me with the error message:

```
[...]
while evaluating the attribute ‘config.preStart’ at /home/m/archive/development/contrib/nixpkgs/nixos/modules/services/misc/taskserver.nix:193:7:
getting attributes of path ‘/tmp/taskd.log’: No such file or directory
```

I don't see my error.
