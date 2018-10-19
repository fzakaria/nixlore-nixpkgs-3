From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: init at 1.0.4
Date: Fri, 19 Oct 2018 06:57:55 +0000
Message-ID: <48614.rc226548920@nixpkgs.nixlore.dev>
In-Reply-To: <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
References: <48614@nixpkgs.nixlore.dev> <48614.patch.10e029829c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48614#discussion_r226548920
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kube-prompt/default.nix b/pkgs/development/tools/kube-prompt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "kube-prompt";
> +    sha256 = "09c2kjsk8cl7qgxbr1s7qd9br5shf7gccxvbf7nyi6wjiass9yg5";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +  description = "An interactive kubernetes client featuring auto-complete using go-prompt.";

Could you please remove the dot at the end of the `description` line.
