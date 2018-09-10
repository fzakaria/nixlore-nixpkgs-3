From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.1 -> 1.9.2
Date: Mon, 10 Sep 2018 08:45:50 +0000
Message-ID: <46454.rc216241498@nixpkgs.nixlore.dev>
In-Reply-To: <46454.rc216207213@nixpkgs.nixlore.dev>
References: <46454@nixpkgs.nixlore.dev> <46454.rc216207213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46454#discussion_r216241498
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -51,6 +51,6 @@ python3Packages.buildPythonApplication rec {
>      homepage = http://ranger.github.io/;
>      license = licenses.gpl3;
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.magnetophon ];
> +    maintainers = [ maintainers.toonn maintainers.magnetophon ];

Woops, that makes a heap of sense. I was mimicking the other entries while editing the list.
