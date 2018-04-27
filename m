From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentimestamps: 0.2.1 -> 0.3.0, opentimestamps-client: 0.5.1 -> 0.6.0
Date: Fri, 27 Apr 2018 20:55:45 +0000
Message-ID: <39599.c385091742@nixpkgs.nixlore.dev>
In-Reply-To: <39599@nixpkgs.nixlore.dev>
References: <39599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39599#issuecomment-385091742
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could prepare a patch to remove all redunant name definitions. Would that be helpful?

I'm not sure it's necessary. There's no huge advantage in having no `name`, so I think it's okay to use it for new/updated packages only.
However, if you feel like doing a PR, don't hesitate.

Btw, I think the more important thing to do is moving all packages out of `python-packages.nix`.
