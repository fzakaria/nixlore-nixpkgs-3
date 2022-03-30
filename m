From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl "name" can be a little surprising when the url has parameters
Date: Wed, 30 Mar 2022 03:40:40 +0000
Message-ID: <88039.c1082588498@nixpkgs.nixlore.dev>
In-Reply-To: <88039@nixpkgs.nixlore.dev>
References: <88039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88039#issuecomment-1082588498
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin not sure thst implies the issue is fixed? For reference, here was the patch at the time: https://github.com/NixOS/nixpkgs/blob/50a5c1853d571c26bab9f22e49e94ff13e1ffc92/pkgs/development/libraries/attr/default.nix#L18

If the API can be used in this way, and doing so yields a name with a query parameter in it, some people get spooked.
