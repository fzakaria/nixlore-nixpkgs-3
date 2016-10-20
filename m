From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On OSX python package breaks on upgrade
Date: Thu, 20 Oct 2016 15:45:47 +0000
Message-ID: <19691.c255145045@nixpkgs.nixlore.dev>
In-Reply-To: <19691@nixpkgs.nixlore.dev>
References: <19691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19691#issuecomment-255145045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't Darwin-specific.

```
$ nix-env -qa python
python-2.6.9
python-2.7.12
python-2.7.12
python-2.7.12
python-2.7.12-bootstrapped-pip-8.1.2
python-3.5.2-bootstrapped-pip-8.1.2
```
