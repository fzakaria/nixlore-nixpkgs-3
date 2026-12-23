From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Wed, 23 Dec 2026 00:19:51 +0000
Message-ID: <604673.c7973179572@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7973179572
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223001951.UmEImJZTRuC1_3EkeX4lb9GkI4fcqAkOKkjgIvZg8N0@z>

Code wise this looks... fine, as far as hacks over hacks go. At this point, as long as it works I'm fine with it. Can't wait to get rid of this and use #531657 instead...

> Anywho, we only got one new hash mismatch and just a few builds where the lockfile needs to be updated. That seems okay to me

I'm not going to attempt to nixpkgs-review this, but that sounds great actually. I'd say we can merge.

Regarding the backport, I'm not sure if we should? At least not as-is, since we might break out-of-tree hashes. I honestly don't know how much to care, given upstream's behaviour.
