From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tut: init at 0.0.2
Date: Sat, 04 Apr 2020 22:24:36 +0000
Message-ID: <84218.rc403544201@nixpkgs.nixlore.dev>
In-Reply-To: <84218.rc403431453@nixpkgs.nixlore.dev>
References: <84218@nixpkgs.nixlore.dev> <84218.rc403431453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84218#discussion_r403544201
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tut/default.nix b/pkgs/applications/misc/tut/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "RasmusLindroth";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0c44mgkmjnfpf06cj63i6mscxcsm5cipm0l4n6pjxhc7k3qhgsfw";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A TUI for Mastodon with vim inspired keys.";

Completely forgot I could simply log in and commit your suggestion :sweat_smile:
