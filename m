From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.8.5.0
Date: Mon, 15 Jul 2019 14:34:03 +0000
Message-ID: <64704.rc303468228@nixpkgs.nixlore.dev>
In-Reply-To: <64704.rc303214359@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev> <64704.rc303214359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704#discussion_r303468228
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/spago/default.nix b/pkgs/development/web/spago/default.nix
> @@ -0,0 +1,54 @@
> +{ pkgs ? import <nixpkgs> {} }:

Yeah, I should've noticed earlier. It's fixed now, thanks!
