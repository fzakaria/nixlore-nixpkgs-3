From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: init at 0.6.1
Date: Sat, 31 Aug 2019 10:06:58 +0000
Message-ID: <67713.rc319718735@nixpkgs.nixlore.dev>
In-Reply-To: <67713.rc319711284@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev> <67713.rc319711284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713#discussion_r319718735
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A network proxy for Wayland clients (applications)";
> +    longDescription = ''
> +      waypipe is a proxy for Wayland clients. It forwards Wayland messages and
> +      serializes changes to shared memory buffers over a single socket. This
> +      makes application forwarding similar to ssh -X feasible.
> +    '';
> +    homepage    = https://mstoeckl.com/notes/gsoc/blog.html;

Removed it (was for alignment but that doesn't work well with `longDescription` and it's probably a bad idea in general).
