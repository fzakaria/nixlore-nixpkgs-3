From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: unstable-2019-05-11 -> 2.1.7
Date: Fri, 28 Feb 2020 19:56:59 +0000
Message-ID: <79073.rc385894422@nixpkgs.nixlore.dev>
In-Reply-To: <79073.patch.0969cb845fbf@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev> <79073.patch.0969cb845fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073#discussion_r385894422
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
> @@ -1,25 +1,33 @@
> [...]
>      longDescription = ''
>        Chatterino is a chat client for Twitch chat. It aims to be an
>        improved/extended version of the Twitch web chat. Chatterino 2 is
>        the second installment of the Twitch chat client series
>        "Chatterino".
> -  '';
> +    '';
>      homepage = "https://github.com/fourtf/chatterino2";

```suggestion
    homepage = "https://github.com/Chatterino/chatterino2";
```
