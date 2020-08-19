From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mattermost service does not evaluate on NixOS-18.09
Date: Wed, 19 Aug 2020 00:27:29 +0000
Message-ID: <53835.c675783595@nixpkgs.nixlore.dev>
In-Reply-To: <53835@nixpkgs.nixlore.dev>
References: <53835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53835#issuecomment-675783595
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need this https://github.com/NixOS/nixpkgs/blob/54eb2d10184124a8bd6cc01ff815c30aa8aebf35/nixos/modules/services/web-apps/mattermost.nix#L9. sounds like we need to backport.
