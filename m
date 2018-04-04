From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-shell: init at 0.0.1
Date: Wed, 04 Apr 2018 16:11:10 +0000
Message-ID: <38433.c378656957@nixpkgs.nixlore.dev>
In-Reply-To: <38433@nixpkgs.nixlore.dev>
References: <38433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38433#issuecomment-378656957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-shell also respects overlays for building VMs and the current user profile/shell environment: https://github.com/Mic92/nixos-shell/blob/master/share/nixos-shell/nixos-shell.nix#L5
