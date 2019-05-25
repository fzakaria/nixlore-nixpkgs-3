From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Sat, 25 May 2019 10:14:12 +0000
Message-ID: <61743.c495902561@nixpkgs.nixlore.dev>
In-Reply-To: <61743@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#issuecomment-495902561
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is needed in case one wants to use wg-quick on NixOS.

I'm probably missing something, but can't we use `netwokring.wg-quick` (`nixos/modules/services/networking/wg-quick.nix`) for that?
