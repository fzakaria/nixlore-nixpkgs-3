From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.14.9 -> 9.14.10
Date: Mon, 27 Jan 2020 13:02:42 +0000
Message-ID: <78561.c578736472@nixpkgs.nixlore.dev>
In-Reply-To: <78561@nixpkgs.nixlore.dev>
References: <78561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78561#issuecomment-578736472
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://downloads.isc.org/isc/bind9/9.14.10/RELEASE-NOTES-bind-9.14.10.html

> * Fixed a GeoIP2 lookup bug which was triggered when certain libmaxminddb versions were used. [GL #1552]
> * Fixed several possible race conditions discovered by ThreadSanitizer.
