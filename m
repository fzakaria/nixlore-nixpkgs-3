From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix
Date: Sat, 17 Dec 2016 16:08:31 +0000
Message-ID: <20637.c267770703@nixpkgs.nixlore.dev>
In-Reply-To: <20637@nixpkgs.nixlore.dev>
References: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267770703
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the approach of node2nix is entirely different: basically it's yarn
for Nixpkgs, building node_modules itself.

Looking at the huge list of issues yarn has had, it seems like that is very
hard to do correctly.

i think the approach of running yarn in offline mode is much more
maintainable.

On Sat, Dec 17, 2016, 4:30 PM Maarten Hoogendoorn <notifications@github.com>
wrote:

> I started to patch node2nix to support importing a yarn.lock file in
> svanderburg/node2nix#28 <https://github.com/svanderburg/node2nix/pull/28>.
>
> I'm closing this issue and proposing that we move the discussion to that
> PR.
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/20637#issuecomment-267768726>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlofvaFJfPOuPS91etznaQKDk2kWkks5rJAArgaJpZM4K6DHj>
> .
>
