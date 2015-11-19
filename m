From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Thu, 19 Nov 2015 08:32:59 +0000
Message-ID: <11086.c157988574@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157988574
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to occur quite often:

Found duplicated packages in closure for dependency 'pip':
  pip 7.1.2 (/nix/store/disif394n3vhf4fylnd187347hgdbqlj-python-3.4.3-bootstrapped-pip-7.1.2/lib/python3.4/site-packages)
  pip 6.0.8 (/nix/store/yryhm9ca2jd8h6iyqvw7xclbisvp7wkz-python3-3.4.3/lib/python3.4/site-packages)

On Thu, Nov 19, 2015 at 8:46 AM, Domen Kožar notifications@github.com
wrote:

> About 2k packages fail to build, this is going to take a while :)
> https://headcounter.org/hydra/jobset/iElectric/python-wip
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/11086#issuecomment-157978217.
