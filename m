From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:02:27 +0000
Message-ID: <28228.c322067312@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322067312
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, leaving the merging to one side because it's tricky and we can do it later.

What do you think about this point that I made?
>I also note that nix files that evaluate to lists are going to be awkward for tools no matter where they are - in your alternate suggestion, what does the tool do with such a file in overlays? It seems just as stuck as if it were in overlays.nix.

If that's true then it looks like your alternative has the same problem with tools, in which case I think my suggestion is the simplest thing that gets us some of what we want.
