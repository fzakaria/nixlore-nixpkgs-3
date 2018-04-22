From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Sun, 22 Apr 2018 22:56:57 +0000
Message-ID: <39336.c383418974@nixpkgs.nixlore.dev>
In-Reply-To: <39336@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#issuecomment-383418974
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes this makes it a bit clearer: https://gist.github.com/Infinisil/568c8915033266df0d18280951e4e012#file-strace-L6185-L6203

    openat(AT_FDCWD, "/tmp//osqueryd.paul.root.log.ERROR.20180423-005306.2352", O_WRONLY|O_CREAT|O_EXCL, 0664)

It seems to have the logger path set to "" at that point :/
