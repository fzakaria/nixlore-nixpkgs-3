From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Tue, 19 Nov 2019 21:52:24 +0000
Message-ID: <73741.c555732529@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-555732529
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really wish `gitea` would advertise itself the fact that they have no ability to support LTS as users might not understand the implications of hosting the software... 

@tomfitzhenry if you're behind a private network and have a trusted set of users you could make use of https://nixos.org/nixos/options.html#services.gitea.package

@etu maybe we should consider mentioning something about no LTS in the options documentation.
