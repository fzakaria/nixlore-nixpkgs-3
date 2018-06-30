From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Sat, 30 Jun 2018 15:24:12 +0000
Message-ID: <39981.c401547621@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401547621
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets continue the python discussion here: https://discourse.nixos.org/t/continuation-discussion-about-python-infrastructure/441.

Back to topic: I've added another commit that un-pins two dependencies. I think that can remain its own commit, since it touches the arb packages as well and is a good example of the kind of maintenance work that will be needed to keep sage working.

Since this has been open and ready for review without major changes or objections for a while now, can we merge this? Maybe someone else can verify that sage builds for them before that. But I've rebuild from scratch after garbage-collecting, so I would be surprised if someone else got different results.
