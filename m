From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Mon, 09 Apr 2018 06:12:37 +0000
Message-ID: <38513.c379644390@nixpkgs.nixlore.dev>
In-Reply-To: <38513@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#issuecomment-379644390
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you propose to disable the unfree build by default?
What I’m trying to do is to use the entirely free clementine build by default and clementineUnfree comes with libspotify. Both variants will be prebuilt on Hydra so noone will have to recompile locally.
I may be misunderstanding you, but why would you want to solve this with override parameters only?
