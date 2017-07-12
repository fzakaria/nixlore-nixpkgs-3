From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to maintain a long-lived custom nixpkgs tree?
Date: Wed, 12 Jul 2017 14:15:39 +0000
Message-ID: <27312.c314782668@nixpkgs.nixlore.dev>
In-Reply-To: <27312@nixpkgs.nixlore.dev>
References: <27312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27312#issuecomment-314782668
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everybody for the feedback. It's very helpful. I need to reflect a bit.

Basically it seems like I will have some subset of these repos:

1. My own application code, all by itself.
2. My overlays to nixpkgs, separate from the application and from nixpkgs repos.
3. My nixpkgs fork, providing the basis for the overlay.

I have to decide which repos I really need, which code will go into each one, how closely they will be synced with related forks, and how this whole picture will impact my workflow. Separating things can avoid git-related problems (like conflicts) but I have to think about losing git-related benefits too (like bisecting to troubleshoot.)

I'll let you know what I come up with :). More food for thought would be welcome still...
