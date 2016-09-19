From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Nix claims to be manylinux compatible
Date: Mon, 19 Sep 2016 12:14:48 +0000
Message-ID: <18484.c247976981@nixpkgs.nixlore.dev>
In-Reply-To: <18484@nixpkgs.nixlore.dev>
References: <18484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18484#issuecomment-247976981
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh just typed this one up - it can be pulled into a single command

``` python
import _manylinux
assert not _manylinux.manylinux1_compatible
```
