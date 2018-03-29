From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quaternion seems to miss some (runtime) qt dependencies
Date: Thu, 29 Mar 2018 10:49:32 +0000
Message-ID: <37697.c377197805@nixpkgs.nixlore.dev>
In-Reply-To: <37697@nixpkgs.nixlore.dev>
References: <37697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37697#issuecomment-377197805
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am currently updating my thinkpad. Before the update, cantata worked. After the update (without reboot), cantata started as well. Cantata is here installed via `nix-env -IA nixos.cantata` and there is no update for it available... so I _assume_ that it works.

I just installed quaternion via `nix-env -iA nixos.quaternion` and it works, too.
