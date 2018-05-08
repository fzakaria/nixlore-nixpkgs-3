From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Click doesn't like locale of Python 3, preventing pipenv from working
Date: Tue, 08 May 2018 02:03:44 +0000
Message-ID: <40146.c387261235@nixpkgs.nixlore.dev>
In-Reply-To: <40146@nixpkgs.nixlore.dev>
References: <40146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40146#issuecomment-387261235
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this was caused by my ubuntu version of pipenv that I forgot was installed on my system. But, I get the same propblem with nixpkgs' pipenv. I feel this may be related to #38991 . On my system, only the following is set:

```
echo $LOCALE_ARCHIVE
/nix/store/8kw71xqs5bz6s68dylv6y13082zn0023-glibc-locales-2.27/lib/locale/locale-archive
```
