From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "redmine: mark as broken"
Date: Sat, 04 Nov 2017 08:39:12 +0000
Message-ID: <31211.c341881071@nixpkgs.nixlore.dev>
In-Reply-To: <31211@nixpkgs.nixlore.dev>
References: <31211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31211#issuecomment-341881071
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Able to build is one thing but this package was marked as broken because of [multiple security vulnerabilities](https://lwn.net/Alerts/681237/) in it.

[According the the Redmine project](https://www.redmine.org/projects/redmine/wiki/Security_Advisories) itself the v2.5.2 we have here _is_ affected by CVE-2015-8474 / CVE-2015-8346 / CVE-2015-8473 / CVE-2015-8537

That version is ~3y old anyway, so what it really needs is a serious refresh.
