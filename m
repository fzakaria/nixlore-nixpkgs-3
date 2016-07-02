From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: include date in standard output
Date: Sat, 02 Jul 2016 15:47:23 +0000
Message-ID: <16663.c230108095@nixpkgs.nixlore.dev>
In-Reply-To: <16663@nixpkgs.nixlore.dev>
References: <16663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16663#issuecomment-230108095
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just add it to the output? JSON is usually open for extension so it shouldn't break existing tools.
