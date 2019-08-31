From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/modules/services/x11/hardware/: add cmt module
Date: Sat, 31 Aug 2019 19:41:59 +0000
Message-ID: <67241.c526860081@nixpkgs.nixlore.dev>
In-Reply-To: <67241@nixpkgs.nixlore.dev>
References: <67241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67241#issuecomment-526860081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed trailing whitespace and commit message. I'm still not sure if
> this is the right commit message to have since there are no examples
> for making new modules so please let me know if it's not following the
> formatting.

Since you're adding new packages and new modules in the same commit, I
think it would be fine to just phrase the commit message as if you were
adding the package.

> For ChromiumOS there needs to be
> [this](https://github.com/kcalvinalvin/ChromiumOS_License/blob/master/LICENSE)
> text included.
>
> I wasn't quite sure how to go about it so I just made a repo for it
> but it seems like github just added BSD3 to the repo. If there is a
> better way of going about it, I'll certainly do so.

This is just the standard 3-Clause BSD license, with appropriate
substitutions made for the names of the project and authors. So we can
just use licenses.bsd3. Otherwise we'd end up with an entry in
licenses.nix for every project and it would be tens of thousands of
lines long.
