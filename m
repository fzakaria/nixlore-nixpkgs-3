From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Sun, 08 Sep 2019 07:15:29 +0000
Message-ID: <65069.c529176988@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-529176988
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let assume the problem is around `ccpd` not `cups`

I create `mtest.sh` and run with

```
sudo ./mtest.sh |& tee mtest.out
```

Please let me know if this help or not.
https://gist.github.com/wizzup/ae200415454789279da25812777d366a
