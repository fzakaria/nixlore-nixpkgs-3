From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tensorflow: fix #77626
Date: Tue, 03 Mar 2020 18:58:29 +0000
Message-ID: <81633.rc387227283@nixpkgs.nixlore.dev>
In-Reply-To: <81633.patch.1c0de27df32d@nixpkgs.nixlore.dev>
References: <81633@nixpkgs.nixlore.dev> <81633.patch.1c0de27df32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81633#discussion_r387227283
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_0/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_0/default.nix
> @@ -0,0 +1,376 @@
> [...]
> +
> +  version = "0.26.0";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bazelbuild/bazel/";
> +    description = "Build tool that builds code quickly and reliably";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.mboes ];

cc @mboes
