From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: fix for building docker 1.7, which doesn't compile with Go 1.5
Date: Sun, 23 Aug 2015 19:51:11 +0000
Message-ID: <9411.c133909991@nixpkgs.nixlore.dev>
In-Reply-To: <9411@nixpkgs.nixlore.dev>
References: <9411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9411#issuecomment-133909991
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's better to pass in `go = go_1_4` when importing docker, so api of the function doesn't change.
