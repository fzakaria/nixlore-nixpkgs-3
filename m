From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Sat, 05 Oct 2019 18:09:59 +0000
Message-ID: <70276.c538674962@nixpkgs.nixlore.dev>
In-Reply-To: <70276@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#issuecomment-538674962
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah I think it might be easier to extend the existing `qt5` module to support those other settings, and then after this `qt4`. I'm pretty sure the gtk side of things would be completely blocked by https://github.com/NixOS/nixpkgs/issues/54150, but I think the changes for qt could be perfectly fine now.
