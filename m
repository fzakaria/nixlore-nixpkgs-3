From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/bash: Let bash-completion lazy load scripts
Date: Sun, 10 Dec 2017 12:29:11 +0000
Message-ID: <32534.c350544922@nixpkgs.nixlore.dev>
In-Reply-To: <32534@nixpkgs.nixlore.dev>
References: <32534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32534#issuecomment-350544922
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so the whole loop over `$NIX_PROFILE` can be removed really. Want me to add that?
