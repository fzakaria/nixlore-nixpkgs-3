From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Torch is busted
Date: Thu, 24 Oct 2019 04:51:39 +0000
Message-ID: <71888.c545743284@nixpkgs.nixlore.dev>
In-Reply-To: <71888@nixpkgs.nixlore.dev>
References: <71888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71888#issuecomment-545743284
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be pedantic: Dependencies in the torch distribution are already marked as broken. One cannot currently build a top level torch derivation as it's deps are marked broken.

Does this constitute being marked broken already? Not sure.

Does being marked broken for such a long time mean we should remove it? I think so.
