From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add autoSuspend option
Date: Sun, 07 Jul 2019 00:14:48 +0000
Message-ID: <63790.r258605193@nixpkgs.nixlore.dev>
In-Reply-To: <63790@nixpkgs.nixlore.dev>
References: <63790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63790#pullrequestreview-258605193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, build a system and `/etc/dconf/profiles/gdm` is the expected contents
and did a `dconf dump` for the profile and it has the expected settings set.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
