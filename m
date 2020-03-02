From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 02 Mar 2020 11:26:42 +0000
Message-ID: <81490.r367127477@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#pullrequestreview-367127477
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

By forcing the user to choose a value this satisfies the argument against unknowingly locking people out of their systems, as well as the argument for a more secure default :+1:

If there were to be any change to this PR I might suggest that since this will impact a large number of users we might add an assertion which explains the situation nicer than the existing `openFirewall` referenced but not declared error, which isn't overly nice or clear.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
