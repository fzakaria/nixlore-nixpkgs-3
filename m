From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:19:35 +0000
Message-ID: <48494.rc236830905@nixpkgs.nixlore.dev>
In-Reply-To: <48494.rc236826760@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.rc236826760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236830905
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcpretty/default.nix b/pkgs/development/tools/xcpretty/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    updateScript = ./update;
> +  };
> +
> +  meta = with lib; {
> +    description     = "Flexible and fast xcodebuild formatter ";
> +    homepage        = https://github.com/supermarin/xcpretty;
> +    license         = licenses.mit;
> +    maintainers     = with maintainers; [

Heh, I didn't even notice that.
