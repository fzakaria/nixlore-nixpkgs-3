From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlocate incorrectly warns about lack of user support
Date: Thu, 16 May 2019 11:55:57 +0000
Message-ID: <30864.c493036878@nixpkgs.nixlore.dev>
In-Reply-To: <30864@nixpkgs.nixlore.dev>
References: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864#issuecomment-493036878
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ which locate
/run/wrappers/bin/locate
$ file /run/wrappers/bin/locate
/run/wrappers/bin/locate: setgid executable, regular file, no read permission
$ ls -lh /run/wrappers/bin/locate
-r-x--s--x 1 root mlocate 18K May 16 13:00 /run/wrappers/bin/locate
```
