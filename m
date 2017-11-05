From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Sun, 05 Nov 2017 06:20:50 +0000
Message-ID: <31137.rc148948977@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148726302@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148726302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148948977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Messaging and emailing app that combines common web applications into one";
> +    homepage = http://rambox.pro;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ gnidorah ];
> +    platforms = platforms.linux;

I agree with you. Just some offtopic: some nixpkgs macOS users don't agree, see discussion https://github.com/NixOS/nixpkgs/pull/20670#issuecomment-264135635
