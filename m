From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Fri, 03 Mar 2017 21:54:00 +0000
Message-ID: <22945.c284080493@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-284080493
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that was short-lived. The Hydra evaluator needs far more memory than `nix-instantiate` for some reason. N.B. If Hydra runs OOM and you have to do a hard restart, Hydra will immediately OOM after you reboot... effectively making Hydra a DoS attack.
