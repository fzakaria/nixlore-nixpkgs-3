From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: run test
Date: Sat, 02 Jan 2027 16:10:10 +0000
Message-ID: <607947.c8310983419@nixpkgs.nixlore.dev>
In-Reply-To: <607947@nixpkgs.nixlore.dev>
References: <607947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607947#issuecomment-8310983419
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package built fine on my machine, even after the latest rebase.



> are those tests timing dependent? if they fail on high load, they will definitely fail very often on hydra.

Im not sure what the tests do since I'm not really familiar with the codebase myself. This was mainly to prevent future packaging bugs similar to #604914.

I'll try looking into the code base and your log to see if there's anything to improve.
