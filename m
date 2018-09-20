From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Thu, 20 Sep 2018 05:59:22 +0000
Message-ID: <46724.c423049756@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#issuecomment-423049756
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other words, this is what the directory looked like on my machine:

```
$ ll /var/lib/emby/ProgramData-Server/plugins
total 58K
drwxr-xr-x  3 emby emby   6 Aug  6 18:39 ./
drwxr-xr-x 12 emby emby  12 Aug 18 03:04 ../
drwxr-xr-x  2 emby emby   4 Aug  6 18:43 configurations/
-r--r--r--  1 emby emby 40K Jan  1  1970 Emby.Server.CinemaMode.dll
-r--r--r--  1 emby emby 13K Jan  1  1970 IMVDb.dll
-r--r--r--  1 emby emby 34K Jan  1  1970 OpenSubtitles.dll
```

Apparently everything in there needed to be +w.
