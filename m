From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kops: restructure package to maintain multiple versions in the future
Date: Mon, 05 Aug 2019 14:09:08 +0000
Message-ID: <64242.rc310623291@nixpkgs.nixlore.dev>
In-Reply-To: <64242.rc310596766@nixpkgs.nixlore.dev>
References: <64242@nixpkgs.nixlore.dev> <64242.rc310596766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64242#discussion_r310623291
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -1,44 +1,54 @@
> [...]
> +          description = "Easiest way to get a production Kubernetes up and running";
> +          homepage = https://github.com/kubernetes/kops;
> +          license = licenses.asl20;
> +          maintainers = with maintainers; [offline zimbatm];
> +          platforms = platforms.unix;
> +        };
> +      } // attrs');
> +in {

not sure if done correctly
