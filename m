From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Guidance for packaging packages providing Python bindings
Date: Sat, 15 Sep 2018 03:35:34 +0000
Message-ID: <40835.c421527558@nixpkgs.nixlore.dev>
In-Reply-To: <40835@nixpkgs.nixlore.dev>
References: <40835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40835#issuecomment-421527558
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `toPythonModule` supposed to work with `nix-shell`? When I try it, it doesn't even add Python to the `PATH`, let alone add the package to the `PYTHONPATH`. How does `PYTHONPATH` get set in `nix-shell`?
