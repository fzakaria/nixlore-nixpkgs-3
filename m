From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Invalid integer '4294967295'" prevents installation of latest NixOS unstable ISO on i686
Date: Sat, 01 Sep 2018 12:57:49 +0000
Message-ID: <45902.c417857989@nixpkgs.nixlore.dev>
In-Reply-To: <45902@nixpkgs.nixlore.dev>
References: <45902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45902#issuecomment-417857989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't want to wait, I think you can pass
```
-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz
```
to the `nixos-install` command.
