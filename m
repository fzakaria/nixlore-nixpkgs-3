From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Sun, 08 Sep 2024 15:51:28 +0000
Message-ID: <81490.c2336733995@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-2336733995
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, the posts that were strongly negative misunderstood the PR

To be fair, the author didn't bother to update the summary and if the summary says "__sshd__: disable openFirewall __by default__", it's fine to already say "no" if you feel that way.

That being said, to me the current approach seems like yet another annoyance pushed to the end user of this NixOS module which is why I prefer the current default. If people strongly feel they don't want to expose their sshd onto the Internet, they may still disable it.

> Opening SSH port on firewall is a security risk and it should be blocked by default.

Is it though? I mean, I'm probably a little biased, but I've seen numerous SSH installations being exposed to the internet and that's the way how these were deployed.
