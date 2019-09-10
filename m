From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Tue, 10 Sep 2019 20:43:32 +0000
Message-ID: <67243.rc322952708@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r322952708
X-GitHub-Login: aanderse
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

- Is there an upstream issue tracking this?
- Is there any simple tools that could convert our generated yaml into a format `dynomite` can understand?
