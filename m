From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Tue, 03 Dec 2019 17:09:58 +0000
Message-ID: <73968.c561264849@nixpkgs.nixlore.dev>
In-Reply-To: <73968@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#issuecomment-561264849
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mat8913 Could you take the diff that touches the upower package at https://github.com/NixOS/nixpkgs/pull/74903/commits/56b4d68f92e9e3120b040855e255dbba57ebdbdb and apply it here?

That way you don't have to make it load the config from the package in that PR, then rebase this and undo this.
