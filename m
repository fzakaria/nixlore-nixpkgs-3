From: "instantepiphany" <instantepiphany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install google-chrome (404).
Date: Wed, 23 Aug 2017 11:01:25 +0000
Message-ID: <25880.c324295462@nixpkgs.nixlore.dev>
In-Reply-To: <25880@nixpkgs.nixlore.dev>
References: <25880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-324295462
X-GitHub-Login: instantepiphany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue.

I am very thankful that I get to use NixOS on my machines, so with that in mind, could one of the lead developers update us on what is happening?

If I understand correctly, stable 17.03 references chrome versions that are out of date, and so aren't mirrored anywhere.

I thought for a minute that they should be mirrored on Hydra, but Hydra only caches projects it has built, which means it won't cache Chrome as Chrome is non-free, correct?

Is this something that someone with less nixpkgs packaging experience could help update? I have added a few Vim plugins and written a few local packages for basic compiled programs, but don't have nixpkgs experience other than that (apart from using it to manage my personal system).
