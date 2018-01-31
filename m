From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos tests fails depending on its name
Date: Wed, 31 Jan 2018 19:51:41 +0000
Message-ID: <34393.c362050103@nixpkgs.nixlore.dev>
In-Reply-To: <34393@nixpkgs.nixlore.dev>
References: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393#issuecomment-362050103
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand well, the issue is triggered when too long sockets are created, failing when creating different sockets depending on the name of the derivation.
What would be nice, then, is that a error message explains that the derivation name is too long instead of the current behavior. There doesn't seem to be anything else we can do, right ?
