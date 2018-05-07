From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Idea: separate directory for each node package instead of using single `node-packages.nix`
Date: Mon, 07 May 2018 06:48:38 +0000
Message-ID: <28009.c386973616@nixpkgs.nixlore.dev>
In-Reply-To: <28009@nixpkgs.nixlore.dev>
References: <28009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28009#issuecomment-386973616
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think the root problem is that we are just not very good at keeping these things up to date. Adding more files like this will not improve that very much.

I think our best solution is automating the update scripts & having it run on something like Travis daily. See ryantm/nixpkgs-update#12 for discussion on this.
