From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Fri, 05 Jun 2020 22:10:40 +0000
Message-ID: <77714.c639858239@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-639858239
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer.

This PR has been driving my anxiety with all the failures for the past few months.

Happy to take a look at things that do end up breaking in master.

It looks like the [CVEs](https://www.cvedetails.com/vulnerability-list.php?vendor_id=10210&product_id=27460&version_id=0&page=1&hasexp=0&opdos=0&opec=0&opov=0&opcsrf=0&opgpriv=0&opsqli=0&opxss=0&opdirt=0&opmemc=0&ophttprs=0&opbyp=0&opfileinc=0&opginf=0&cvssscoremin=0&cvssscoremax=0&year=0&month=0&cweid=0&order=1&trc=14&sha=1dac7f5ca8bbc4244149334d7c6162dff314f353) only affect <6.2.0, so this can probably wait until 20.09, unless there’s any other reason we should backport.

Thanks guys!
