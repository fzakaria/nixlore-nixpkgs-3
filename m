From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Thu, 09 Apr 2020 18:43:07 +0000
Message-ID: <56446.c611690906@nixpkgs.nixlore.dev>
In-Reply-To: <56446@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#issuecomment-611690906
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering if the generation could be implemented in a way such that the completion are in a single derivation. Currently I'm seeings hunders of `_fish-completion` derivations being built: it's not a big deal but it's quite noisy. Also there is no option to disable the generation, right?
