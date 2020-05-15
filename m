From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -p agda` fails
Date: Fri, 15 May 2020 15:30:05 +0000
Message-ID: <55964.c629311290@nixpkgs.nixlore.dev>
In-Reply-To: <55964@nixpkgs.nixlore.dev>
References: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964#issuecomment-629311290
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has recently been fixed by #76653: `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p agda` works.
