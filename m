From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Wed, 11 Sep 2019 16:40:19 +0000
Message-ID: <67243.rc323344813@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc322952708@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc322952708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r323344813
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,82 @@
> [...]
> +            max_msgs: 300000
> +        '';
> +        type = types.lines;
> +        description = ''
> +          Configuration for dynomite, see <link xlink:href="https://github.com/Netflix/dynomite"/>
> +        '';
> +      };
> +      # Enable as soon as dynomite supports YAML 1.2

i worked around it
