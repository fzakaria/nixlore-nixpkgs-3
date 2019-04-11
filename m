From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/glib-networking: init
Date: Thu, 11 Apr 2019 20:40:26 +0000
Message-ID: <59185.c482303031@nixpkgs.nixlore.dev>
In-Reply-To: <59185@nixpkgs.nixlore.dev>
References: <59185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59185#issuecomment-482303031
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against doing this, but I wonder how useful glib-networking is as a standalone module? I mean most users just want *gnome* they aren't going to care about fine tuned things like glib networking service. Perhaps there is some useful part in making things more modular though. But until we have something like https://github.com/NixOS/rfcs/pull/22 there will be a cost for new modules (albeit very small).
