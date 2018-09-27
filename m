From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.system_preferences: 1.1.0 -> 1.2.0
Date: Thu, 27 Sep 2018 16:32:13 +0000
Message-ID: <45832.c425158753@nixpkgs.nixlore.dev>
In-Reply-To: <45832@nixpkgs.nixlore.dev>
References: <45832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45832#issuecomment-425158753
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) It looks like gnustep.system_preferences [is already failing on hydra aarch64 right now](https://hydra.nixos.org/eval/1481030?filter=gnustep&compare=1481005&full=#tabs-still-fail) (with the same linker errors).

So this is not a regression, and I think it can be merged waiting for someone to fix the build later on. :) (I couldn't quickly figure out a list of supported platforms from `gnustep`, so would assume it defaults to supposed-to-work-on-all)
