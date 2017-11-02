From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 20:43:12 +0000
Message-ID: <31137.rc148653966@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148601981@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148601981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148653966
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,64 +1,14 @@
> [...]
> -    wrapProgram $out/opt/Rambox/rambox --prefix PATH : ${xdg_utils}/bin
> -  '';
> -
> -  meta = with stdenv.lib; {
> -    description = "Free and Open Source messaging and emailing app that combines common web applications into one";
> -    homepage = http://rambox.pro;
> -    license = licenses.mit;
> -    maintainers = [ maintainers.gnidorah ];

:japanese_goblin:
