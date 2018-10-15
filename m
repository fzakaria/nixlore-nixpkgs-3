From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport #46453
Date: Mon, 15 Oct 2018 01:10:24 +0000
Message-ID: <48155.c429680215@nixpkgs.nixlore.dev>
In-Reply-To: <48155@nixpkgs.nixlore.dev>
References: <48155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48155#issuecomment-429680215
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI! Always nice to see backports. Though, I *do not know* whether this should be backported or not. I know next to nothing about the whole haskell world, and also close to nothing to the haskell things in Nixpkgs.

You said: "there's a chance it might break some workflows" and "this shouldn't break any existing code". When not knowing what the original PR did, and even after a quick read through the original PR description, these statements seem antithetical.

Is it possible to:

 1. Get an overview of what the PR changes. (I don't see documentation or release notes updates in the original PR)
 1. A quick overview of what kind of situation this would break a user's workflow, assuming the original workflow wasn't wrong and broken by *whatever this fixes*.

I think (hope) it would help gauge whether this update is relevant to backport.

Thanks!
