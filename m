From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 16 Dec 2019 17:15:33 +0000
Message-ID: <53843.c566155337@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566155337
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @grahamc: with this pr LightDM will launch wayland sessions (just double checked that it works with sway), and you'll be able to use `displayManager.defaultSession` to force LightDM to select the sway session by default :)

This reminds me I have a branch with https://github.com/canonical/lightdm/commit/03f218981733e50d810767f9d04e42ee156f7feb on top of this. Will PR this after, I'm not sure how it works for sway without the commit though (perhaps it uses the key in the session that forces it)
