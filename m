From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:36:12 +0000
Message-ID: <49413.rc475196735@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.b75887a4b1c3@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.b75887a4b1c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475196735
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -39,6 +39,13 @@ let
>        meta.broken = since "12";
>      };
>  
> +    # XXX: this derivation is meant to be overridden by ../../applications/video/epgstation

```suggestion
    # NOTE: this derivation is meant to be overridden by ../../applications/video/epgstation
```
