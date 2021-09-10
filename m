From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.volume-mixer: bring it back and fix it
Date: Fri, 10 Sep 2021 22:22:27 +0000
Message-ID: <87481.c917248122@nixpkgs.nixlore.dev>
In-Reply-To: <87481@nixpkgs.nixlore.dev>
References: <87481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87481#issuecomment-917248122
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at #137131. Note that my proposed patch framework works on top of the already compiled extensions.gnome.org sources, thus some non-trivial adjustments may be required to the patch.

I'd appreciate if you tried to rebase this on top of my PR to test out the patch mechanism. But I can also give it a shot myself if you tell me which patches I need to apply (when ignoring the compilation setup).
