From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Sat, 31 Aug 2019 11:39:05 +0000
Message-ID: <66830.rc319721164@nixpkgs.nixlore.dev>
In-Reply-To: <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r319721164
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = [
> +    readline
> +    tcl
> +    tk
> +  ];
> +
> +  # Substitute hardcoded /usr/bin/... links with store links
> +  postPatch = ''

@jtojnar does this look fine to you?
