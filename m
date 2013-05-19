From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add quodlibet-2.5: GTK+ based music player written in Python
Date: Sun, 19 May 2013 04:23:45 +0000
Message-ID: <481.c18112201@nixpkgs.nixlore.dev>
In-Reply-To: <481@nixpkgs.nixlore.dev>
References: <481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481#issuecomment-18112201
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's nothing wrong with your pull request as-is even if you don't have time/experience/desire to figure out the plugin mess. I simply ran out of time to do nixos things for a few days. I also understand that you don't want approach #1(many people don't, even though this is the way other apps work right now).
@viric: I have another twist on the wrapper idea: what if we wrap by default apps installed via nix-env and don't wrap apps installed by nixos, by overriding some global config when importing nixpkgs in nixos?
