From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Mon, 19 Feb 2018 10:50:26 +0000
Message-ID: <35162.rc169041118@nixpkgs.nixlore.dev>
In-Reply-To: <35162.patch.dfcba8a8e752@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev> <35162.patch.dfcba8a8e752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#discussion_r169041118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    pyperclip
> +    six
> +    pyparsing
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Enhancements for standard library's cmd module";
> +    homepage = http://packages.python.org/cmd2/;

404
