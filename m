From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 16 Oct 2017 19:27:49 +0000
Message-ID: <30450.rc144944034@nixpkgs.nixlore.dev>
In-Reply-To: <30450.patch.9059d1229b02@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev> <30450.patch.9059d1229b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#discussion_r144944034
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/kubectl/default.nix b/pkgs/tools/admin/kubectl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Kubernetes command line tool";
> +    longDescription = "The kubernetes command line tool. This package has the program: kubectl";
> +    license = licenses.asl20;
> +    homepage = "https://kubernetes.io/docs/user-guide/kubectl";
> +    maintainers = with maintainers; [ jthompson ];

should be `jamesthompson'
