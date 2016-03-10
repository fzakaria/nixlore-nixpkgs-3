From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-db > man
Date: Thu, 10 Mar 2016 22:56:33 +0000
Message-ID: <13816.c195088353@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816#issuecomment-195088353
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'll remove the PAGER changes and keep less as a dependency just for man to avoid issues with ssh users, and work on trimming man-db down. Would that work for you @edolstra ?
