From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild pollutes current directory with "result" symlink
Date: Fri, 29 Jan 2016 10:25:47 +0000
Message-ID: <12665.c176683090@nixpkgs.nixlore.dev>
In-Reply-To: <12665@nixpkgs.nixlore.dev>
References: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665#issuecomment-176683090
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most probably a regression in https://github.com/NixOS/nixpkgs/pull/12324.

I suspect it broke tests http://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents but I haven't verified that yet.
