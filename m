From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Wed, 02 Mar 2016 23:07:07 +0000
Message-ID: <12072.c191484864@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-191484864
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do too get this error still and I can't install mysql to user profile.

```
$ nix-env -iA nixos.mysql                                                                                                                                                
installing ‘mariadb-10.1.9’
building path(s) ‘/nix/store/0l8vqmcqng2ykiws4hxhavpzzh4mq4sh-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/b9799ll2ji4s505s6vy27wsh8zy8wsnz-mariadb-10.1.9-lib/bin/mysql_config’ and ‘/nix/store/6833bdiydb9ldv1j5dzgzqg1y1yh514d-mariadb-10.1.9/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/vv3akfnfbvbqym1p50iind80l5q2wfd0-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/vv3akfnfbvbqym1p50iind80l5q2wfd0-user-environment.drv’ failed
```
