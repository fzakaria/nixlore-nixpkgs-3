From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.18 -> 1.19
Date: Mon, 06 Feb 2017 11:43:55 +0000
Message-ID: <22416.c277658703@nixpkgs.nixlore.dev>
In-Reply-To: <22416@nixpkgs.nixlore.dev>
References: <22416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22416#issuecomment-277658703
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpsl was disabled in 9e38b81af856cd69f3f8d62b52b68e81d6356c33. IMHO it's okay to keep it disabled by default because it would only be needed this in rare cases.

Regarding the other libraries, I agree that we should add them as they should be useful and are probably in the system closure anyway. I adopted the package a while ago because not maintainer was listed but never got around overhauling the expression.

I've put it on my todo-list and would also package libidn2 if no one beats me before 17.03 is branched off. Thanks for mentioning me.
