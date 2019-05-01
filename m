From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:11:59 +0000
Message-ID: <60380.rc280140682@nixpkgs.nixlore.dev>
In-Reply-To: <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280140682
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    exec = "ramboxpro";
> +    type = "Application";
> +    desktopName = "Rambox Pro";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Messaging and emailing app that combines common web applications into one";
> +    homepage = http://rambox.pro;

```suggestion
    homepage = https://rambox.pro;
```
(nitpick)
