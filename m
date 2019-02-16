From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Sat, 16 Feb 2019 13:00:17 +0000
Message-ID: <53834.c464345082@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-464345082
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After re-testing, I am fine with using the `_checkouts` directory. I swear I tested previously and the link/directory name needed to be the exact same as the application name. That apparently is not the case. So I will revert to using the `_checkouts` directory.

I think the issue with the derivation name is still a problem though. We could have two derivations. `rebar3Release` and `rebar3Escriptize` that inherit from the same builder. Similar to what we are doing with building Erlang.
