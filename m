From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.gnome3-xorg: port to python/rewrite
Date: Sun, 22 Dec 2019 01:07:25 +0000
Message-ID: <73938.c568223941@nixpkgs.nixlore.dev>
In-Reply-To: <73938@nixpkgs.nixlore.dev>
References: <73938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73938#issuecomment-568223941
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made this match the gnome3.nix test because that works reliably. Until the python driver doesn't poll the cli for waiting on systemd units, using them in this test will not work.
