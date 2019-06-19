From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.13.0 -> 1.13.1
Date: Wed, 19 Jun 2019 10:38:48 +0000
Message-ID: <63260.c503506487@nixpkgs.nixlore.dev>
In-Reply-To: <63260@nixpkgs.nixlore.dev>
References: <63260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63260#issuecomment-503506487
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse: The build for `k9copy` fails since 2019-04-11: https://hydra.nixos.org/job/nixpkgs/trunk/k9copy.x86_64-linux/all?page=0
```
/build/k9copy/src/xine/main.cpp:31:10: fatal error: kaboutdata.h: No such file or directory
 #include <kaboutdata.h>
          ^~~~~~~~~~~~~~
compilation terminated.
```
And according to Wikipedia the last release is more than 4 years old - is this software still relevant or should we remove it?
