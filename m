From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Sun, 23 Feb 2020 13:13:36 +0000
Message-ID: <80871.c590067519@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590067519
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change seems to be `unitConfig.DefaultDependencies = false;` for my config at least?
