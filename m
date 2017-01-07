From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sat, 07 Jan 2017 22:54:41 +0000
Message-ID: <21734.c271115956@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271115956
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a proof of concept I tried to implement it here: https://github.com/NixOS/nixpkgs/commit/45dcfb368cccc345ec4c1f7e7ddbabe9e047910e


to run update for pdf2odt from above commit you need to run: ``nix-shell maintainers/scripts/update.nix --argstr package pdf2odt``
