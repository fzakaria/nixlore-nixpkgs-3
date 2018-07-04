From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask doesn't work with nix-shell
Date: Wed, 04 Jul 2018 12:24:07 +0000
Message-ID: <42924.c402463449@nixpkgs.nixlore.dev>
In-Reply-To: <42924@nixpkgs.nixlore.dev>
References: <42924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42924#issuecomment-402463449
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no syntax error: this is perfectly valid bash. But Werkzeug is trying to execute it as Python.
