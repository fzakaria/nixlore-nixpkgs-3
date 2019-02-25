From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Mon, 25 Feb 2019 17:39:25 +0000
Message-ID: <56037.rc259938528@nixpkgs.nixlore.dev>
In-Reply-To: <56037.patch.020e024506ab@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev> <56037.patch.020e024506ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#discussion_r259938528
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-2.nix b/nixos/tests/prometheus-2.nix
> @@ -0,0 +1,35 @@
> +import ./make-test.nix {
> +  name = "prometheus-2";

Any reason you didn't set `meta.maintainers` here?
