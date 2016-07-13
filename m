From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Wed, 13 Jul 2016 15:11:44 +0000
Message-ID: <16911.c232386504@nixpkgs.nixlore.dev>
In-Reply-To: <16911@nixpkgs.nixlore.dev>
References: <16911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16911#issuecomment-232386504
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edolstra: our use case is for physical servers where we want to be able to tell remote datacenter personnel to properly shut down a machine that they a) have no accounts on and b) they get feedback that it's done by the machine powering down instead of rebooting. This helps if you do not necessarily have monitors around.

We've been practising this for years in our setup and it is one of those small safety belts that help you during bad times. :)
