From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client has no .desktop file
Date: Tue, 21 Jul 2015 04:31:50 +0000
Message-ID: <8858.c123153638@nixpkgs.nixlore.dev>
In-Reply-To: <8858@nixpkgs.nixlore.dev>
References: <8858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8858#issuecomment-123153638
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
You're correct that the teamspeak client doesn't make a .desktop file. I'm the maintainer for teamspeak-client, but I don't use a file manager/menu to run apps so I don't notice these things. :) I can add an item, although there don't seem to be any good icons for it. Did you find a decent icon for it?

Btw, if you have an issue/PR related to a specific package then it's best to mention them in your issue so that they get notified about it. You can find the maintainer/s from the teamspeak default.nix definition metadata and the lib/maintainers.nix file in this repo.
