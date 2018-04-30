From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Mon, 30 Apr 2018 12:28:35 +0000
Message-ID: <39438.c385384206@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-385384206
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I did rebase on latest nixos-unstable (channels/nixos-unstable), minikube evaluated to `/nix/store/k2zs1s8sr6sc4c0fh5dik5pgsvpq3kfh-minikube-0.26.0-bin`.

@akazakov Passing the version manually works for me. Can you check if passing it automatically works if we patch `hack/get_k8s_version.py` to the version we're trying to build?
