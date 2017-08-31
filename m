From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Thu, 31 Aug 2017 22:35:14 +0000
Message-ID: <27958.c326438507@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-326438507
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more [discussion](https://lists.strongswan.org/pipermail/users/2017-August/011455.html) on the strongSwan list I simplified the test by starting all machines in parallel again and setting `start_action=trap` on both carol and moon. I haven't been able to reproduce the earlier NO_PROPOSAL_CHOSEN error after many test runs so I'm fairly confident it works reliably now.
