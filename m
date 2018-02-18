From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Sun, 18 Feb 2018 18:27:08 +0000
Message-ID: <34872.c366536139@nixpkgs.nixlore.dev>
In-Reply-To: <34872@nixpkgs.nixlore.dev>
References: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872#issuecomment-366536139
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you used the github squash-merge option, so we get a nice clean history without the reviewer having to double check that the claimed "no-op" manual rebase and squash is actually so :+1:

I see some other mergers don't use it, though -- it might be worth noting something in https://nixos.org/nixpkgs/manual/#idm140737316961072 to encourage doing so when the individual commits don't contain particularly useful information.
