From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a recipe for installing "watch" from procps (#2227)
Date: Tue, 15 Apr 2014 13:05:30 +0000
Message-ID: <2253.c40478522@nixpkgs.nixlore.dev>
In-Reply-To: <2253@nixpkgs.nixlore.dev>
References: <2253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2253#issuecomment-40478522
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does procps compile on Darwin at all? I wonder whether it might a better to copy the `watch` binary out of the procps derivation rather then duplicating the build instructions.
