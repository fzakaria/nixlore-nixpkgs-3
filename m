From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Thu, 20 Jun 2019 19:09:00 +0000
Message-ID: <63503.c504146629@nixpkgs.nixlore.dev>
In-Reply-To: <63503@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#issuecomment-504146629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so you know, I created an [issue](https://gitlab.com/danielhones/pycategories/issues/19) upstream to fix the tests in the Pipy package. I prefer we maintain total compatibility with that.

Responding to that issue here

> I package the git repository, rather than the Pipy package. That seems wrong, as I would have to make sure I was using in Nix the same commit you used in Pipy, or things would be very confusing.

I don't see a reason why it would be difficult to match the versions, the repo has the tags https://gitlab.com/danielhones/pycategories/-/tags/v1.1.0 which should correspond with what's on [PyPI](https://pypi.org/project/pycategories/#history). But actually having the tests in the sdist would be best :+1:
