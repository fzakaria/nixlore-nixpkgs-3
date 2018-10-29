From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Mon, 29 Oct 2018 12:39:40 +0000
Message-ID: <49384.c433894741@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-433894741
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this related to the delayed channel update but it seems hydra had a huge backlog of build jobs. It seem like it is still building a nixpkgs:trunk version from 4 days ago (https://hydra.nixos.org/jobset/nixpkgs/trunk/evals?page=2).
