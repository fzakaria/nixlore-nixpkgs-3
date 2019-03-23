From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: 2.0.14 -> 2.0.16
Date: Sat, 23 Mar 2019 10:13:01 +0000
Message-ID: <57681.c475857499@nixpkgs.nixlore.dev>
In-Reply-To: <57681@nixpkgs.nixlore.dev>
References: <57681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57681#issuecomment-475857499
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub Thanks for looking into this.

`jasper` looks a bit messy in general.. I am tempted to argue for just marking it as insecure with the list of known vulnerabilities. (CVE-2018-18873 CVE-2018-19139	CVE-2018-19539	CVE-2018-19540	CVE-2018-19541	CVE-2018-19542	CVE-2018-19543	CVE-2018-20570	CVE-2018-20584	 CVE-2018-20622	CVE-2018-9252).

Looking through the mentioned issues there seem to be a few more patches available and some that can be improved upon. (e.g. https://github.com/mdadams/jasper/pull/200, https://github.com/mdadams/jasper/issues/182, https://github.com/mdadams/jasper/issues/164).

I think we can safely merge and backport this change already but should keep an eye out on further patches and releases
