From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pull requests becoming stale
Date: Mon, 11 Jun 2018 20:11:23 +0000
Message-ID: <41793.c396370902@nixpkgs.nixlore.dev>
In-Reply-To: <41793@nixpkgs.nixlore.dev>
References: <41793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41793#issuecomment-396370902
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, interesting. I was thinking that repo was used for the builder of OfBorg, but it's also the bot itself.

I think the following issues are very much related:

* [Ping meta.maintainers](https://github.com/NixOS/ofborg/issues/70)
* [Automatic Merging Implementation](https://github.com/NixOS/ofborg/issues/112)
* [Feature Request: Automatic merging](https://github.com/NixOS/ofborg/issues/104)

Should another issues be created to notfy that a PR is becoming stale? The exact details are yet to be defined, but I can imagine something that a reminder for people of a PR being inactive for some time could bump the activity again.
