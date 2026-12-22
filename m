From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jay: init modules and add myself as maintainers list
Date: Tue, 22 Dec 2026 13:15:08 +0000
Message-ID: <600167.c7952297318@nixpkgs.nixlore.dev>
In-Reply-To: <600167@nixpkgs.nixlore.dev>
References: <600167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600167#issuecomment-7952297318
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222131508.hxPFCALuklDHEN1NtQVADtvw401_enFgM_sxRKtAqOM@z>

> > Additionally, I've seen that your nixos module doesn't produce a config file for [jay](https://mahkoh.github.io/jay/book/configuration/index.html). Do you want it to configure without nixos or is the config file generator just missing?
>
> actually, i wasn't planning to do the config declarative thingy, maybe thats more of a home-manager burden. for now i just want jay to work in my system.

To be honest, I don't think this will work as expected. Could you please add/run some tests to verify that jay meets the minimum requirements for functioning as a Wayland compositor? For example, creates it a '<name>.desktop' file so that it can be found by other sessions and window managers, such as the GameScope session? Also, please provide a screenshot of the current default session that a user can expect if they use programs.jay.enable = true. Users shouldn't be faced with a black window and be left wondering what's going on.
