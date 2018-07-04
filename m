From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libvmi: init at 0.12
Date: Wed, 04 Jul 2018 02:03:26 +0000
Message-ID: <42683.rc199992113@nixpkgs.nixlore.dev>
In-Reply-To: <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev> <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683#discussion_r199992113
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    homepage = "http://libvmi.com/";
> +    description = "A C library for virtual machine introspection";
> +    longDescription = ''
> +      LibVMI is a C library with Python bindings that makes it easy to monitor the low-level
> +      details of a running virtual machine by viewing its memory, trapping on hardware events,
> +      and accessing the vCPU registers.
> +    '';
> +    license = with licenses; [ gpl3 lgpl3 ];

Why double licensed? I can only find LGPL3.0 in their repo
