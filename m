From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pstreams library
Date: Fri, 18 Oct 2019 11:24:41 +0000
Message-ID: <71320.rc336443202@nixpkgs.nixlore.dev>
In-Reply-To: <71320.patch.98b487bd6420@nixpkgs.nixlore.dev>
References: <71320@nixpkgs.nixlore.dev> <71320.patch.98b487bd6420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71320#discussion_r336443202
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pstreams/default.nix b/pkgs/development/libraries/pstreams/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "POSIX Process Control in C++";
> +    longDescription = ''
> +      PStreams allows you to run another program from your C++ application and
> +      to transfer data between the two programs similar to shell pipelines.
> +
> +      In the simplest case, a PStreams class is like a C++ wrapper for the

This description is way too long.
long descriptions usually look like this https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/9/default.nix#L364
