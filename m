From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Mon, 21 May 2018 10:23:41 +0000
Message-ID: <40835.c390615319@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-390615319
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a bit of explanation was given in https://github.com/NixOS/nixpkgs/pull/40470 (basically add a `py` output) and then use toPythonModule from python-packages.nix
