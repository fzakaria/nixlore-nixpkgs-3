From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/bash: Let bash-completion lazy load scripts
Date: Sun, 10 Dec 2017 12:39:51 +0000
Message-ID: <32534.c350545551@nixpkgs.nixlore.dev>
In-Reply-To: <32534@nixpkgs.nixlore.dev>
References: <32534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32534#issuecomment-350545551
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the loop can be removed because this will disable obsolete completions installed into the user profile. (The system profile completions will be loaded from `/etc/bash_completion.d/` regardless.)
