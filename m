From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 15:53:02 +0000
Message-ID: <87083.c624732634@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#issuecomment-624732634
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempt:

```
$ nix-shell -A pkgs.cnijfilter-common.cnijfilter-3_80

[nix-shell] $ phases="configurePhase buildPhase" genericBuild
configuring
libs
bash: pushd: libs: No such file or directory

exit
```

Any idea what I'm doing wrong?
