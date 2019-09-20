From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-slack: Init at 2019-08-18
Date: Fri, 20 Sep 2019 19:28:11 +0000
Message-ID: <68850.rc326771945@nixpkgs.nixlore.dev>
In-Reply-To: <68850.rc326764914@nixpkgs.nixlore.dev>
References: <68850@nixpkgs.nixlore.dev> <68850.rc326764914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68850#discussion_r326771945
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, pidgin }:
> +
> +stdenv.mkDerivation {
> +  pname = "purple-slack";

Should be resolved in latest force push :)
