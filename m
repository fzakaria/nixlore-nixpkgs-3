From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Mon, 12 Nov 2018 20:57:30 +0000
Message-ID: <45412.c438025977@nixpkgs.nixlore.dev>
In-Reply-To: <45412@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#issuecomment-438025977
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I have made all of the changes that you requested. I have also tested that it works on my local machine.

Support for all most recent minecraft versions: 1.12.2, 1.13.0, 1.13.1, 1.13.2

Adding options for setting server properties. Everything is backed up if overwritten. Can easily control the version of minecraft-server running with `services.minecraft-server.package`. Assertion to ensure that eula is agreed to.
