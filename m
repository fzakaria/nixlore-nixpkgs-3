From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a command_not_found_handler for zsh
Date: Thu, 03 Mar 2016 23:26:34 +0000
Message-ID: <13608.c192018058@nixpkgs.nixlore.dev>
In-Reply-To: <13608@nixpkgs.nixlore.dev>
References: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608#issuecomment-192018058
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `programs.sqlite` comes from the NixOS channel:

```
$ realpath /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite 
/nix/store/s3bg8v39p5fmw7axgqp6dva5zh3rpryr-nixos-15.09.1076.9220f03/nixos/programs.sqlite
```
