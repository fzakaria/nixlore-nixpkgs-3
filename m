From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 1.7.3 -> 1.7.4
Date: Mon, 21 May 2018 20:01:48 +0000
Message-ID: <40830.c390765431@nixpkgs.nixlore.dev>
In-Reply-To: <40830@nixpkgs.nixlore.dev>
References: <40830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40830#issuecomment-390765431
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything preventing us from removing the `pythonPackages.udiskie` alias, which was added for backward compatibility?
It does not even work as expected: `python2Packages.udiskie` is the same as `python3Packages.udiskie`.

cc @FRidh
