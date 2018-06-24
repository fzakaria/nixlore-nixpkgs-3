From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.4 -> 1.10.5
Date: Sun, 24 Jun 2018 15:52:30 +0000
Message-ID: <42498.c399766512@nixpkgs.nixlore.dev>
In-Reply-To: <42498@nixpkgs.nixlore.dev>
References: <42498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42498#issuecomment-399766512
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Tried that with other PR's as well. As mentioned, we should look into making the kubernetes tests better. But can confirm that `nix-build nixos/tests/kubernetes/dns.nix` and `nix-build nixos/tests/kubernetes/rbac.nix` passes locally on my machine. As far as I'm concerned, this can be merged.
