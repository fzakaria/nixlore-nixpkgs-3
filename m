From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Thu, 25 Jun 2020 15:59:08 +0000
Message-ID: <79391.c649646638@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-649646638
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat sorry to ask again, but can you restart https://hydra.nixos.org/build/122904723 (and the affected ones)?

I could build `/nix/store/3s5igrmpnp2g4c0727b6xzj34lxyjrzn-bash-completion-2.10` locally and all of the newly failing builds (compared to staging-next) are broken because of this.
