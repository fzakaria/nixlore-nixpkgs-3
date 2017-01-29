From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: 4.56 -> 4.61
Date: Sun, 29 Jan 2017 17:03:56 +0000
Message-ID: <22227.c275928145@nixpkgs.nixlore.dev>
In-Reply-To: <22227@nixpkgs.nixlore.dev>
References: <22227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22227#issuecomment-275928145
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can run:

```bash
$ nix-shell -p nox --command 'nox-review pr 22227'
=== Reviewing PR 22227 : glpk: 4.56 -> 4.61
==> Fetching base (master)
[…]
/nix/store/xi00s2zvcaydj4xsq2v507gyw92v01sk-octave-4.2.0
/nix/store/m17sd5wxd7fyvy8wli5x00dj0spisclj-pure-glpk-0.5
/nix/store/l3zr2kwawc1qdbh46ljc8mcn2b174mv3-glpk-4.61
Result in /run/user/1000/nox-review-8ssmd2_a
total 0
lrwxrwxrwx 1 lsix lsix 56 29 janv. 17:30 result -> /nix/store/xi00s2zvcaydj4xsq2v507gyw92v01sk-octave-4.2.0
lrwxrwxrwx 1 lsix lsix 57 29 janv. 17:30 result-2 -> /nix/store/m17sd5wxd7fyvy8wli5x00dj0spisclj-pure-glpk-0.5
lrwxrwxrwx 1 lsix lsix 53 29 janv. 17:30 result-3 -> /nix/store/l3zr2kwawc1qdbh46ljc8mcn2b174mv3-glpk-4.61
$ /nix/store/xi00s2zvcaydj4xsq2v507gyw92v01sk-octave-4.2.0/bin/octave --version
octave: X11 DISPLAY environment variable not set
octave: disabling GUI features
GNU Octave, version 4.2.0
Copyright (C) 2016 John W. Eaton and others.
This is free software; see the source code for copying conditions.
There is ABSOLUTELY NO WARRANTY; not even for MERCHANTABILITY or
FITNESS FOR A PARTICULAR PURPOSE.

Octave was configured for "x86_64-pc-linux-gnu".

Additional information about Octave is available at http://www.octave.org.

Please contribute if you find this software useful.
For more information, visit http://www.octave.org/get-involved.html

Read http://www.octave.org/bugs.html to learn how to submit bug reports.
```
