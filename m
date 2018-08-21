From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] singular: 4.1.1p2 -> 4.1.1p3
Date: Tue, 21 Aug 2018 21:30:10 +0000
Message-ID: <45439.c414828196@nixpkgs.nixlore.dev>
In-Reply-To: <45439@nixpkgs.nixlore.dev>
References: <45439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45439#issuecomment-414828196
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I generally prefer to go through PRs. In this case especially because I need ofBorg to see if the tests fail on other platforms. So I'll keep this open until the cddlib issue is resolved.

Yes, ofBorg testing is nice.

>I already did a lot of `git bisect skip` hoping that I can get around the huge rebuilds but it looks like I'll just have to wait for them.

Maybe you want to look at https://github.com/NixOS/nixpkgs/pull/45442 and related discussion at the commit being reverted.
