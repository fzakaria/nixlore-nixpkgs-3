From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Mon, 23 Dec 2019 02:19:54 +0000
Message-ID: <63103.c568330832@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-568330832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @disassembler @worldofpeace as the `20.03` release managers can we possibly get some direction, or at least blessing on merging this PR?
> 
> If @rnhmjoj is able to rebase this and resolve all merge conflicts should we merge this and deal with issues as they arise? After 6 months of @rnhmjoj seeking feedback/testing/review on this I'm not sure how much more feedback we're going to receive.
> 
> Any input from release managers, especially on a PR of this scope, is always greatly valued.

I have no reason however to believe this PR could cause such a serious issue because I'm not aware of its exact changes.

I believe this change would have went in better if it wasn't in one go catching as many uses at once.
But that's still **greatly** appreciated, that takes a lot of effort. I do understand certain changes go under the radar without the right people for review or feedback. We only just merged https://github.com/NixOS/nixpkgs/pull/53843, and that was purposed at the beginning of this year. So similarly, something like this shouldn't go in without a review from at least a few people. I can find some time look at the changes, I do believe this belongs in 20.03.
