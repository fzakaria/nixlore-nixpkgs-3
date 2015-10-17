From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cherry pick firefox update to release-15.09
Date: Sat, 17 Oct 2015 07:28:31 +0000
Message-ID: <10430.c148892920@nixpkgs.nixlore.dev>
In-Reply-To: <10430@nixpkgs.nixlore.dev>
References: <10430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10430#issuecomment-148892920
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs fine on my machine. I'll merge it.

Travis build failure is probably transient. Some excerpts:

```
exporting git://git.process-one.net/oneteam/oneteam.git (rev 066cd861ea4436bbe363f032c58a746a1cac7498) into /nix/store/ywhc7rwdy44x7snmv8311cmpn89i28x6-oneteam-066cd86
```

...

```
fatal: unable to connect to git.process-one.net:

git.process-one.net[0: 54.221.227.245]: errno=Connection timed out

Unable to checkout 066cd861ea4436bbe363f032c58a746a1cac7498 from git://git.process-one.net/oneteam/oneteam.git.

builder for ‘/nix/store/60rb45yr6dl8sg3m4ydbmbik34mw4lpk-oneteam-066cd86.drv’ failed with exit code 1
```
