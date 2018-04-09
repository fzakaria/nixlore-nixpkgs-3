From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea, nix.allowedUsers to @wheel in the hardened profile?
Date: Mon, 09 Apr 2018 18:14:07 +0000
Message-ID: <38645.c379844355@nixpkgs.nixlore.dev>
In-Reply-To: <38645@nixpkgs.nixlore.dev>
References: <38645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38645#issuecomment-379844355
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, I think it would make sense to set it to `@users` by default (so that e.g. system daemons can't run Nix operations).
