From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noisy output from nixos-rebuild with dictd enabled
Date: Thu, 09 Feb 2017 21:08:43 +0000
Message-ID: <22442.c278774215@nixpkgs.nixlore.dev>
In-Reply-To: <22442@nixpkgs.nixlore.dev>
References: <22442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22442#issuecomment-278774215
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well.. you have `dictdWordnet` instead of `dictdDBs.wordnet` but your rebuild doesn't output that the attribute is missing, which it should since it isn't in top-level, so it seems unrelated to the change f59a1ee660060232891789cef8951cb9dfd9aeb9. On the other hand I seem to be able to reproduce your output so I'll look into it.
