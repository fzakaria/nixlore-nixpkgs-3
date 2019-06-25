From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Tue, 25 Jun 2019 13:29:49 +0000
Message-ID: <63578.c505445336@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-505445336
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea. ```ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket"``` should do the trick.
