From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sun, 01 Dec 2019 17:32:46 +0000
Message-ID: <74767.rc352360331@nixpkgs.nixlore.dev>
In-Reply-To: <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r352360331
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  /* postFixup = ''
> +    wrapQtApp "$out/bin/twinkle"
> +    ''; */
> +
> +  meta = with stdenv.lib; {
> +    description = "Twinkle is a SIP-based VoIP client";
> +    homepage = http://twinkle.dolezel.info/;

```suggestion
    homepage = "http://twinkle.dolezel.info/";
```
since https://github.com/NixOS/rfcs/pull/45 was accepted
