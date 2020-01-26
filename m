From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ParaView with additional python-packages
Date: Sun, 26 Jan 2020 19:35:34 +0000
Message-ID: <78438.c578535060@nixpkgs.nixlore.dev>
In-Reply-To: <78438@nixpkgs.nixlore.dev>
References: <78438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78438#issuecomment-578535060
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe calling wrapWrapper with `--prefix` instead of `--set` in the paraview derivation.
A cleaner solution might be to implement `withPackages` in paraview likewise wthin python.
