From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kernel and openssh update for release-16.03
Date: Sat, 12 Nov 2016 11:06:24 +0000
Message-ID: <20359.c260115702@nixpkgs.nixlore.dev>
In-Reply-To: <20359@nixpkgs.nixlore.dev>
References: <20359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20359#issuecomment-260115702
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to NEWS file ab{put,build}-sourceforge were removed in 5.0. So this package shouldn't build for more than a year by now. Could somebody more experienced with NixOS than I clarify the issue?

```
* Version 5.0 (released 2008-11-25)
...
** abput, abput-sourceforge, abput-testdrive: Remove.
** abbuild, abbuild-sourceforge: Remove.
Both the SourceForge and TestDrive systems have been shutdown.  The
scripts were of questionable value anyway.
```
