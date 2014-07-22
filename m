From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Tue, 22 Jul 2014 11:56:55 +0000
Message-ID: <2999.c49729078@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-49729078
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d very much suggest sticking to SPDX identifiers (if we can’t supply the full RDF), since these are basically the de facto standard.

I don’t know how useful it is to this specific issue, but here’s a list of FS license detection tools:
- [FOSSology](http://www.fossology.org/projects/fossology) – huge and powerful, but needs a dedicated server
- [Ninka](http://ninka.turingmachine.org) – lightweight, sentence-based, license identification tool for source code
- [BAT](http://www.binaryanalysis.org/en/home) – a great tool for analysing binary code and images
