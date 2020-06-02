From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Tue, 02 Jun 2020 10:51:33 +0000
Message-ID: <67243.rc433787708@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r433787708
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dynomite.nix b/nixos/tests/dynomite.nix
> @@ -0,0 +1,35 @@
> [...]
> +            mbuf_size = 16384;
> +            max_msgs = 300000;
> +          };
> +        };
> +      };
> +    };
> +
> +  testScript = ''

tests are in python now. So you sadly have to convert this to python
