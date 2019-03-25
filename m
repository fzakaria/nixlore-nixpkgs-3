From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Mon, 25 Mar 2019 00:27:37 +0000
Message-ID: <58208.rc268462484@nixpkgs.nixlore.dev>
In-Reply-To: <58208.patch.34b63013b52b@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev> <58208.patch.34b63013b52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#discussion_r268462484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-composer/default.nix b/pkgs/build-support/build-composer/default.nix
> @@ -0,0 +1,222 @@
> +# This file originates from composer2nix

Can the changes be ported to composer2nix? Can it be imported somehow? What does @svanderburg have to say?
