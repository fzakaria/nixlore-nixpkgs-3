From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Fri, 01 Jun 2018 15:38:45 +0000
Message-ID: <41328.c393919427@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-393919427
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
I'm now marked as maintainer and fetch the source from github instead. And there's a tests directory present in the source that I get.

But I still get `Ran 0 tests in 0.000s` regardless if I add a `checkPhase` with `${python.interpreter} -m unittest discover` or not...

So not sure what to test now...
