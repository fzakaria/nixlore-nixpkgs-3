From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 19:58:17 +0000
Message-ID: <21437.c269375075@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269375075
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@georgewhewell unfortunately not. `nix-shell` always assumes `make` should be used. We should look at fixing that somehow.

Anyway, about the tests. We have them so we can check that it works on our system. If upstream doesn't test against certain systems (I don't know whether do or don't) then turning off and on individual tests can be very time consuming at which point you might as well just turn them all off. 

The commits need to be squashed.
