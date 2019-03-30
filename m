From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: init at 3.2.0
Date: Sat, 30 Mar 2019 08:29:41 +0000
Message-ID: <58423.rc270617730@nixpkgs.nixlore.dev>
In-Reply-To: <58423.rc270610911@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev> <58423.rc270610911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423#discussion_r270617730
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast, easy and reliable testing for anything that runs in a browser.";
> +    homepage = https://www.cypress.io;
> +    license = licenses.mit;
> +    platforms = ["x86_64-linux"];
> +    maintainers = with maintainers; [ erosennin tweber acyuta108 ];

Yeah, sure!
