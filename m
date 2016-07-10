From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32 bits builds?
Date: Sun, 10 Jul 2016 21:49:46 +0000
Message-ID: <16829.c231612927@nixpkgs.nixlore.dev>
In-Reply-To: <16829@nixpkgs.nixlore.dev>
References: <16829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16829#issuecomment-231612927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to provide links to Hydra, but we don't have a negative binary caches (yet).

> I don't really see why a release would exist

We have a set of channel-critical builds that can block its update. It's not viable for any single failure to block the channel. Even now it's common that a channel won't update for a few weeks even though there are people trying to fix it up.
