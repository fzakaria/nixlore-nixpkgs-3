From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: dark mode css can be passed as argument
Date: Wed, 01 May 2019 11:29:10 +0000
Message-ID: <60375.c488261170@nixpkgs.nixlore.dev>
In-Reply-To: <60375@nixpkgs.nixlore.dev>
References: <60375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60375#issuecomment-488261170
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean it's broken? Does the default url not work anymore? If it doesn't work, we don't need to be backwards compatible.

Upstream (of the dark mode) will probably fix the issues that currently exists after upstream (slack server side rendered html) broke the dark mode. But this would give more flexibility for the user of the derivation to "fix it" faster. I use dark mode myself at work and it's currently quite unusable on some pages.

And I think that this is a quite nice workaround to be able to patch it easily as a user of NixOS.
