From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to set up PPPoE?
Date: Thu, 03 Dec 2015 19:41:30 +0000
Message-ID: <11438.c161758270@nixpkgs.nixlore.dev>
In-Reply-To: <11438@nixpkgs.nixlore.dev>
References: <11438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11438#issuecomment-161758270
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A long time ago I make a service `ppp.nix` for my home server: https://github.com/osmano807/nixpkgs/blob/9caf0f8f0e70ce37fa5ea400b722a4d44c5e4038/nixos/modules/services/networking/ppp.nix

It worked, but I think I changed it a little and didn't update the github version (made it create a `.service` file for each connection, instead of using `ppp@.service`).
