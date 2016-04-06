From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subversion perl bindings have no RPATH to find libapr-1.so.0
Date: Wed, 06 Apr 2016 12:54:54 +0000
Message-ID: <14495.c206357502@nixpkgs.nixlore.dev>
In-Reply-To: <14495@nixpkgs.nixlore.dev>
References: <14495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14495#issuecomment-206357502
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti and it was working fine in `git-2.7.4`:

```
$ /nix/store/ijlx7dhpgbpw4gsyblv9sfpmap28hh7b-git-2.7.4/bin/git svn
...works ok...
$ /nix/store/6wic6ifyps5y98fdbyaaqbac8i6mr4rc-git-2.8.0/bin/git svn
...crashes badly...
```
