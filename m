From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:52:27 +0000
Message-ID: <16255.c226300466@nixpkgs.nixlore.dev>
In-Reply-To: <16255@nixpkgs.nixlore.dev>
References: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255#issuecomment-226300466
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity -- how is `~/.nix-profile` constructed? For my Qt needs I use a hack that `rm -rf`s all Qt libraries from system path (I don't use KDE so that works okay for me for some reason). One could workaround this similarly for `.nix-profile` (of course that can break applications, but it allows me to run strictly more for some reason).
