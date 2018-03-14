From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Wed, 14 Mar 2018 12:05:59 +0000
Message-ID: <36927.c372998214@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-372998214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 

1. Done.
2. You can just add `cd ${rootDir}` to your `preHook`.
3. Do you think that should be the default behaviour? Or should we just add some stuff to make it easier to rename the archive in `postCreate`, like having a bash variable `$archive` that can be set as in your script: `archive="foobar-$(date +%Y%m%dT%H%M%S)"`?
