From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 15:14:47 +0000
Message-ID: <77444.rc365281264@nixpkgs.nixlore.dev>
In-Reply-To: <77444.patch.3561d103c2f0@nixpkgs.nixlore.dev>
References: <77444@nixpkgs.nixlore.dev> <77444.patch.3561d103c2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444#discussion_r365281264
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/wrapped.nix b/pkgs/servers/mail/mailman/wrapped.nix
> @@ -0,0 +1,17 @@
> +{ runCommand, lib, makePythonPath, makeWrapper

`python3` as parameter instead of individual Python packages
