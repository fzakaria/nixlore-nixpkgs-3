From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-opensteamworks: 1.6.1 -> git-2018-08-02
Date: Tue, 09 Oct 2018 16:53:32 +0000
Message-ID: <48102.rc223781829@nixpkgs.nixlore.dev>
In-Reply-To: <48102.patch.8dd8360ad7ab@nixpkgs.nixlore.dev>
References: <48102@nixpkgs.nixlore.dev> <48102.patch.8dd8360ad7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48102#discussion_r223781829
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix
> @@ -2,22 +2,21 @@
>  
>  stdenv.mkDerivation rec {
>    name = "pidgin-opensteamworks-${version}";
> -  version = "1.6.1";
> +  version = "git-2018-08-02";

On package naming [the manual](https://nixos.org/nixpkgs/manual/#sec-package-naming) rather suggest `unstable-2018-08-02`

Otherwise you get half the repository when looking for "git" https://nixos.org/nixpkgs/manual/#sec-package-naming :)
