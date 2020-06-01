From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Mon, 01 Jun 2020 10:05:22 +0000
Message-ID: <60804.c636756338@nixpkgs.nixlore.dev>
In-Reply-To: <60804@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#issuecomment-636756338
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me.

There's the following comment on one of the other similar PRs: "I'm not sure we actually want to include these sorts of options in NixOS as they increase evaluation time for each user, and are not very complicated. I would prefer we add documentation to the wiki on how to do this." 

Personally, disagree with that comment. I think it's great that NixOS adds even this kind of small and simple options. First, the solution I'm providing isn't trivial (e.g., which package to use for brightness control, how to prevent screen from going blank, how to make it work in non-graphical ttys, what are the key codes in the first place, etc etc). Each user would need to spend time figuring these out. If there exists a very good solution that is probably suitable for almost all users that are interested in the feature, I think it's worth making this kind of simple interface for enabling the feature. At least that's been one of the big things I've been loving about NixOS: high-level but powerful options and well-thought implementations. I wouldn't want to put this to wiki. I'd like to see this in NixOS. But I have it now in my own configuration.nix, so I can live without it being in NixOS. So, close this PR if you think it doesn't belong to nixpkgs. But I'd really like to see this kind of options being part of nixpkgs in general.
