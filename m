From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Tue, 28 Apr 2020 17:11:12 +0000
Message-ID: <86159.c620738949@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-620738949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting @mensinda from IRC:

> To summarize, if you break up the boost packages any further, meson will never be able to find them (or only a part of them). We also need some reliable way to know where the header and library packages are installed.
>
> This would preferably be the mentioned BOOST_* variables, but I am also open to other, sane, alternatives. So no extracting them from a big list that is hard to get (like compiler/linker flags) and has to be post-processed, but loading a NixOS specific *.json file or calling a NixOS specific command that directly returns the wanted directories is fine.

I replied:

> thanks, I will look into that. Would want to make it so that it is useful for others besides NixOS
