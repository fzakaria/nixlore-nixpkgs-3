From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakeroute: init at 0.3
Date: Mon, 21 Nov 2016 23:00:15 +0000
Message-ID: <20620.rc89009095@nixpkgs.nixlore.dev>
In-Reply-To: <20620.patch.d753527bd4bc@nixpkgs.nixlore.dev>
References: <20620@nixpkgs.nixlore.dev> <20620.patch.d753527bd4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20620#discussion_r89009095
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fakeroute/default.nix b/pkgs/tools/networking/fakeroute/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +      Makes your machine appear to be anywhere on the internet
> +      to any host running a (UDP) unix traceroute
> +    '';
> +    homepage = https://moxie.org/software/fakeroute/;
> +    #license = licenses.???;

It's `licenses.bsd3`. In the source files you can see a license text on the top which is the [BSD 3-Clause License](https://opensource.org/licenses/BSD-3-Clause). Though the third clause is oddly numbered as fourth. :goat:
