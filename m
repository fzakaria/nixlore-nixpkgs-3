From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/theming: init
Date: Sat, 05 Oct 2019 18:04:42 +0000
Message-ID: <70276.c538674261@nixpkgs.nixlore.dev>
In-Reply-To: <70276@nixpkgs.nixlore.dev>
References: <70276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70276#issuecomment-538674261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think this module would solve the confusion about us directing people to "install an icon theme". Now there's a declarative way for this to happen. Us lacking an interface like this is why I think its been confusing. Having profiles (not sure if default ones are needed at all) would also make the base freedesktop config simple to expose.
