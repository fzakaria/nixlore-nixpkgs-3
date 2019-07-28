From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: every firefox build gets its own profile by default (FF67+)
Date: Sun, 28 Jul 2019 17:39:34 +0000
Message-ID: <58923.c515781145@nixpkgs.nixlore.dev>
In-Reply-To: <58923@nixpkgs.nixlore.dev>
References: <58923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58923#issuecomment-515781145
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do that but that wouldn't work with former ESR / tor browser and probably a few other things. In the long run that probably makes sense.

I am not sure it is worth the extra code to use the newer (equivalent) option for newer versions and the old one for older versions. There are constantly users that want older firefox versions because of plugins, java, … so we shouldn't just remove them?!
