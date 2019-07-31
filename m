From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: init at 6.1.1
Date: Wed, 31 Jul 2019 08:32:25 +0000
Message-ID: <65622.rc309098624@nixpkgs.nixlore.dev>
In-Reply-To: <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
References: <65622@nixpkgs.nixlore.dev> <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65622#discussion_r309098624
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description     = "Easily and securely send things from one computer to another. Written in Go";
> +    homepage        =  https://schollz.com/software/croc6;
> +    license         = licenses.mit;
> +    maintainers     = with maintainers; [ hugoreeves ];
> +    platforms       = platforms.unix;
> +
> +    longDescription = ''
> +    Croc is a tool that allows any two computers to simply and securely transfer files and folders. AFAIK, croc is the only CLI file-transfer tool does all of the following:

You can indent this since `''` automatically strips `\n`. These two sentences on their own newlines would be good too :+1:
