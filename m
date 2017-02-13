From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: init at 3.4.0
Date: Mon, 13 Feb 2017 13:56:25 +0000
Message-ID: <22725.rc100797320@nixpkgs.nixlore.dev>
In-Reply-To: <22725.patch.e5448ab466ae@nixpkgs.nixlore.dev>
References: <22725@nixpkgs.nixlore.dev> <22725.patch.e5448ab466ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22725#discussion_r100797320
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    six
> +    vobject
> +  ] ++ lib.optional (!pythonPackages.isPy3k) futures;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/insanum/gcalcli;
> +    description = "CLI for Google Calendar";
> +    license = licenses.mit;

are you going to maintain this package?
