From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Tue, 01 Oct 2019 04:50:34 +0000
Message-ID: <70137.r295366323@nixpkgs.nixlore.dev>
In-Reply-To: <70137@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#pullrequestreview-295366323
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM fixes the current issue.

Though there's more PAM_ITEMS that we could map and replace
* https://linux.die.net/man/3/pam_get_item

and it would be good if somehow, all environment variables $SOMETHING
got substituted in the PAM format.

##### TBH, we should be using environment.d for all of these things.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
