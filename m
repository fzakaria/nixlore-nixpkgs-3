From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver is broken on master
Date: Fri, 23 Feb 2018 19:22:11 +0000
Message-ID: <35301.c368112705@nixpkgs.nixlore.dev>
In-Reply-To: <35301@nixpkgs.nixlore.dev>
References: <35301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35301#issuecomment-368112705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it: https://bugzilla.mozilla.org/show_bug.cgi?id=1436830
Sadly, this cannot be applied as is, some manual work seems to be needed.
