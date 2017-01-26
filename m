From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Thu, 26 Jan 2017 14:59:06 +0000
Message-ID: <21955.c275409081@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-275409081
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestions. I was able to get past the `/usr/share` problem (I think). I am using the `pkgsi686Linux.libredirect`.  Right now data is getting to the printer, but then the printer flags some error and refuses to continue. I'm going to hold off on cleaning up my hacks for a PR until I get it end-to-end.
