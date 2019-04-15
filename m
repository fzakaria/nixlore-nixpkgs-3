From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deepin-turbo: init
Date: Mon, 15 Apr 2019 18:03:23 +0000
Message-ID: <59560.c483357357@nixpkgs.nixlore.dev>
In-Reply-To: <59560@nixpkgs.nixlore.dev>
References: <59560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59560#issuecomment-483357357
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't you make it a single module with all deepin options? Maybe you could even use a single option for all of them too then. I'm not a big fan of these trivial modules, but if they're bunched together that sounds much better.

We've discussed this in IRC, and there's certain things that we need a single module for (deepin-menu).
See also https://github.com/NixOS/nixpkgs/issues/59023#issuecomment-483253020

For the deepin desktop specific pieces it could mostly be in the desktopManager module.
Though having things broken up is easier to maintain.
