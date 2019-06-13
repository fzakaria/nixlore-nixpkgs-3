From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 22:09:41 +0000
Message-ID: <63097.rc293596151@nixpkgs.nixlore.dev>
In-Reply-To: <63097.rc293544637@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.rc293544637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r293596151
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wangle/default.nix b/pkgs/development/libraries/wangle/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    gtest
> +    glog
> +    google-gflags
> +    libevent
> +    openssl
> +  ];
> +
> +  enableParallelBuilding = true;

Fixed.
