From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add writeOnly options to the module system
Date: Mon, 05 Nov 2018 12:39:08 +0000
Message-ID: <49766.c435859720@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766#issuecomment-435859720
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just use `internal = true;`? This way people won't even know about the option because it won't appear in the docs.
