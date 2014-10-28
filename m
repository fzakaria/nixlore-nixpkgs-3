From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Tue, 28 Oct 2014 01:05:54 +0000
Message-ID: <4666.c60695887@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60695887
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A less intrusive way would be to simply print a message at every invocation but not stop it in any other way.

Still, someone would need to step up to patch cabal which I think is the actual hurdle here. Either that or a wrapper catching that flag, printing message and passing it on. Either one seems like a hack.
