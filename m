From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Wed, 06 Nov 2019 17:42:12 +0000
Message-ID: <72416.c550421346@nixpkgs.nixlore.dev>
In-Reply-To: <72416@nixpkgs.nixlore.dev>
References: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416#issuecomment-550421346
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can [this](https://github.com/NixOS/nixpkgs/commit/dcc4078492574089a92fef38db8cda527b375e0f#diff-7486899622933139ed04330cdf8be940R523-R527) be relevant?

I noticed this change doing
```console
$ git diff 8bf142e001b 80b42e630b2
```
