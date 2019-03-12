From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Tue, 12 Mar 2019 14:43:03 +0000
Message-ID: <57389.rc264714843@nixpkgs.nixlore.dev>
In-Reply-To: <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.patch.e3521e9d8fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r264714843
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musly/default.nix b/pkgs/applications/audio/musly/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      To use Musly in your application, have a look at the library documentation
> +      or try the command line application included in the package and start generating
> +      some automatic music playlists right away.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ggpeti ];
> +  };
> +}

And while you're at it editing the file you may add a single newline character at the end of file to get rid of this red arrow.
