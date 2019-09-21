From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: 7.2.4 -> 7.3.0
Date: Sat, 21 Sep 2019 13:25:45 +0000
Message-ID: <69202.c533797932@nixpkgs.nixlore.dev>
In-Reply-To: <69202@nixpkgs.nixlore.dev>
References: <69202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69202#issuecomment-533797932
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error with 7.3.0 when trying to sync my email (and it works perfectly fine on master (87a9e5eb3107158cda34baf6fb9a7337e96d9372) with offlineimap 7.2.4):

```
*** Processing account main
 Establishing connection to mail.mbosch.me:993 (main-remote)
 ERROR: While attempting to sync account 'main'
  [Errno 107] Transport endpoint is not connected
 *** Finished account 'main' in 0:00
```

Unfortunately I'm not too familiar with `offlineimap` internals, but do you know what's the issue here? (I can take a look at this as well, but this may take some time :))

Oh and btw, feel free to add me (`maintainers.ma27`) to the maintainer's list as well, I'm probably not too familiar with the codebase (yet), but I use it quite heavily as well and I'm also interested in helping out as well :)
