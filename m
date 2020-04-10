From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.HAP-python: init at 2.7.0
Date: Fri, 10 Apr 2020 19:40:10 +0000
Message-ID: <84895.rc406911698@nixpkgs.nixlore.dev>
In-Reply-To: <84895.rc406906015@nixpkgs.nixlore.dev>
References: <84895@nixpkgs.nixlore.dev> <84895.rc406906015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84895#discussion_r406911698
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HAP-python/default.nix b/pkgs/development/python-modules/HAP-python/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    and not test_send_events \
> +    and not test_not_standalone_aid \
> +    and not test_start_stop_async_acc \
> +    and not test_start_stop_sync_acc'
> +  '';
> +
> +  propagatedBuildInputs =
> +    [ curve25519-donna ed25519 cryptography ecdsa zeroconf ];

Thanks for the quick review!
