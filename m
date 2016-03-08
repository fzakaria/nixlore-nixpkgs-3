From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-containers: add support for creating containers by specifing nixos file
Date: Tue, 08 Mar 2016 20:11:44 +0000
Message-ID: <2385.c193948222@nixpkgs.nixlore.dev>
In-Reply-To: <2385@nixpkgs.nixlore.dev>
References: <2385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2385#issuecomment-193948222
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about something like project specific containers that I place in different repos like Vagrantfiles. It doesn't look elegant for me if I need to modify my main configuration.nix when I clone/move/delete project workspaces.
