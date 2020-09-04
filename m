From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxPython_4_0 is not built for darwin
Date: Fri, 04 Sep 2020 09:02:39 +0000
Message-ID: <86040.c687022623@nixpkgs.nixlore.dev>
In-Reply-To: <86040@nixpkgs.nixlore.dev>
References: <86040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86040#issuecomment-687022623
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've kinda given up on `wxWidgets` stuff, at least until the next `wxPython` release which i hope will either be built based on a `wxWidgets` release or be compatible with the latest release (i have no reason to believe this would be the case though)

> Opinions on how to proceed?

if you have a diff that fixes a package, i recommend you make a PR

`wxPython` 4.0.7 seems to work with the `wxWidgets` 3.0.4, it seems reasonable to assume the same would be true for `wxmac` 3.0.4
