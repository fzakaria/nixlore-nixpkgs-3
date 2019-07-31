From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: init at 6.1.1
Date: Wed, 31 Jul 2019 09:52:54 +0000
Message-ID: <65622.rc309133582@nixpkgs.nixlore.dev>
In-Reply-To: <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
References: <65622@nixpkgs.nixlore.dev> <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65622#discussion_r309133582
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Easily and securely send things from one computer to another";
> +    homepage = https://github.com/schollz/croc;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hugoreeves ];
> +
> +    longDescription = ''
> +      Croc is a command line tool written in Go that allows any two computers to simply and securely transfer files and folders.

**highly of nitpick nature**: can you break at `to` and add newline separating `Croc does all of the following`?
