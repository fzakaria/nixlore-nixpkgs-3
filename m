From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 06 Jul 2020 01:36:52 +0000
Message-ID: <22789.rc449946113@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.f39db69d2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r449946113
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libverto/default.nix b/pkgs/development/libraries/libverto/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      libraries are unable to write asynchronous code because they are unable to
> +      pick an event loop. This is particularly true of libraries who want to be
> +      useful to many applications who use loops that do not integrate with one
> +      another or which use home-grown loops. libverto provides a loop-neutral
> +      async api which allows the library to expose asynchronous interfaces and
> +      offload the choice of the main loop to the application.
> +    '';
> +    homepage = https://github.com/latchset/libverto/;

```suggestion
    homepage = "https://github.com/latchset/libverto/";
```
