From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: switch to parameterized and thereby fix Hydra test
Date: Tue, 06 Feb 2018 11:53:01 +0000
Message-ID: <34643.c363400054@nixpkgs.nixlore.dev>
In-Reply-To: <34643@nixpkgs.nixlore.dev>
References: <34643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34643#issuecomment-363400054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped through `python-packages.nix` and `development/python-modules/` and this was the only occurence of `nose-parameterized`.
