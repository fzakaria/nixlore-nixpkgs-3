From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 20
Date: Wed, 01 Feb 2017 17:40:44 +0000
Message-ID: <22342.c276726308@nixpkgs.nixlore.dev>
In-Reply-To: <22342@nixpkgs.nixlore.dev>
References: <22342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22342#issuecomment-276726308
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2016-8610: OpenSSL considers it non-security-critical, has quietly fixed it last September.

CVE-2016-7056: Seems to be about 1.0.1 but not 1.0.2 and 1.1.0, but I am unsure. Patch is simple enough: http://seclists.org/oss-sec/2017/q1/68 Debian seems to use it only for 1.0.1

CVE-2017-3731: we have the fixed versions

CVE-2016-7055: ditto

CVE-2017-3732: ditto

2015-year advisory with a minor fresh update seems ignorable.
