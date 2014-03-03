From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Mon, 03 Mar 2014 12:50:28 +0000
Message-ID: <1434.c36507066@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36507066
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, having a static bash just for `system` and `popen` is another idea but there's the problem you pointed out plus the additional bother of needing two versions of bash at all. I think separate derivations are preferable, but YMMV of course.
