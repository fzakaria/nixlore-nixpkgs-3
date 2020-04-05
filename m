From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: init at 1.17.3+k3s1
Date: Sun, 05 Apr 2020 16:52:46 +0000
Message-ID: <84325.rc403728084@nixpkgs.nixlore.dev>
In-Reply-To: <84325.patch.fd56d4445c3e@nixpkgs.nixlore.dev>
References: <84325@nixpkgs.nixlore.dev> <84325.patch.fd56d4445c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84325#discussion_r403728084
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -0,0 +1,233 @@
> +with import <nixpkgs> {};

this line fails to build on hydra: https://hydra.nixos.org/build/116132269
