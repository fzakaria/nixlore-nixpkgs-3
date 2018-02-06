From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: switch to parameterized and thereby fix Hydra test
Date: Tue, 06 Feb 2018 12:17:59 +0000
Message-ID: <34643.c363405360@nixpkgs.nixlore.dev>
In-Reply-To: <34643@nixpkgs.nixlore.dev>
References: <34643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34643#issuecomment-363405360
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I grepped through python-packages.nix and development/python-modules/ and this was the only occurence of nose-parameterized.

Thanks for your clarification, then you're right :)

> Let's just get rid of this deprecated package as it simplifies things.

I wasn't sure at first if we should really drop this package, however I think that you might be right.
<del> Currently preparing a PR for `dateparser` to get rid of the old dependency :-) </del>

EDIT: @dotlambda was faster, thank you :-D
