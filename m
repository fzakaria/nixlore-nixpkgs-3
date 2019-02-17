From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.37 -> 2.4.38
Date: Sun, 17 Feb 2019 12:22:18 +0000
Message-ID: <55925.c464450342@nixpkgs.nixlore.dev>
In-Reply-To: <55925@nixpkgs.nixlore.dev>
References: <55925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55925#issuecomment-464450342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also note that there are 3 CVE security items mentioned, 2 of which likely apply to us:

https://www-us.apache.org/dist/httpd/CHANGES_2.4

If there is no specific reason against I would suggest be backport this to 18.09.
