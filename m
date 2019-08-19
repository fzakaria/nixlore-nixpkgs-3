From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome-terminal: init
Date: Mon, 19 Aug 2019 23:38:15 +0000
Message-ID: <66990.c522794469@nixpkgs.nixlore.dev>
In-Reply-To: <66990@nixpkgs.nixlore.dev>
References: <66990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66990#issuecomment-522794469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `environment.vte.enable*Integration` is the best I can think of.

Edit: even better is `programs.$shell.vteIntegration`
