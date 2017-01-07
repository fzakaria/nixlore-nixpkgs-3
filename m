From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops not installing because pyjwt tests fail
Date: Sat, 07 Jan 2017 13:17:33 +0000
Message-ID: <21730.c271083317@nixpkgs.nixlore.dev>
In-Reply-To: <21730@nixpkgs.nixlore.dev>
References: <21730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21730#issuecomment-271083317
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a look at pyjwt, it seems it shouldn't depend on pycrypto anymore anyway. Unfortunately I can't test it right away since my Nix is broken at the moment.
