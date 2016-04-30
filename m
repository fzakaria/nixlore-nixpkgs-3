From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Sat, 30 Apr 2016 18:48:50 +0000
Message-ID: <15096.c215986797@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-215986797
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes I agree with your interpretation: enable is a verb, enabled is a state, to my mind anyway. Not a big fan of "enabled", though, "manager" would be better, IMO, but still not perfect ...
EDIT: "enabled" implies a binary state space, so it really is semantically inappropriate.

More importantly, I wonder whether itemizing the possibilities in the docstring is required, won't that duplicate information already present in the enum?
