From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Fri, 18 Mar 2016 23:03:03 +0000
Message-ID: <13890.c198572749@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-198572749
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I need a concrete example (ideally of an actual historical vulnerability) walking through how you'd use this info and why it's significantly better than what we have. I think the idea of NixOS being accessible to people unable to edit a config file is nice, but far off in the future, and in any case it would make much more sense IMO to just write a script that takes the current system config and runs replaceDependencies automatically and switches the config.
