From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/parsoid: fix service by reinstating nodePackages.parsoid
Date: Tue, 25 Feb 2020 09:22:27 +0000
Message-ID: <80998.c590766632@nixpkgs.nixlore.dev>
In-Reply-To: <80998@nixpkgs.nixlore.dev>
References: <80998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80998#issuecomment-590766632
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be a good candidate for backporting... However its a bit tricky because the node-package set needs to be regenerated for 20.03.
