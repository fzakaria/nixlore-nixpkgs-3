From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sway: module
Date: Mon, 20 Feb 2017 23:43:28 +0000
Message-ID: <23030.c281207155@nixpkgs.nixlore.dev>
In-Reply-To: <23030@nixpkgs.nixlore.dev>
References: <23030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23030#issuecomment-281207155
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it in VM, either leaving out the configFile option out or not having i3 installed, seems to make sway work, atleast a bit. Couldn't get terminator or firefox to load for some reason, but may not be related to this module?
