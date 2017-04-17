From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: init at 1.2.0
Date: Mon, 17 Apr 2017 15:10:13 +0000
Message-ID: <24927.c294505516@nixpkgs.nixlore.dev>
In-Reply-To: <24927@nixpkgs.nixlore.dev>
References: <24927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24927#issuecomment-294505516
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merge this anyway despite the existence of the overlay, for the following reason:

- the overlay seems to address only native compiler targets
- there are still some performance issues with the self-written toml parser: https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg36074.html
- rustup is somewhat a defacto standard within the rust community. For people like me who works with upstream projects, it is helpful to be able to use the same scripts and commands to reproduce a test environment like travis ci.
