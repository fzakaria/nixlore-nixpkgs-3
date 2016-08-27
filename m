From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "audit: 2.4.4 -> 2.6.6"
Date: Sat, 27 Aug 2016 11:16:17 +0000
Message-ID: <18027.c242911409@nixpkgs.nixlore.dev>
In-Reply-To: <18027@nixpkgs.nixlore.dev>
References: <18027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18027#issuecomment-242911409
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm The revert was my "triage" of sorts since I didn't know I could disable audit... ~~Regardless, I'm now going to start pulling audit version one at a time and find a good - and hopefully - recent one that works. When that happens I'll push that in and I'll ask around the irc on how to bisect the package itself. Ideally, I'll have a patch. Maybe even upstream? We'll see... ;)~~

Oh I forgot nix going from 2.4.4 -> 2.6.6 meant there's a whole system to compile that depends on audit... :( Well, that's not going to happen I'm afraid. Disabling is next up the agenda? I'll look it up...
