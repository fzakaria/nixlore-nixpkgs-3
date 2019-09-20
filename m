From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-slack: Init at 2019-08-18
Date: Fri, 20 Sep 2019 19:10:19 +0000
Message-ID: <68850.rc326766170@nixpkgs.nixlore.dev>
In-Reply-To: <68850.patch.a19182309643@nixpkgs.nixlore.dev>
References: <68850@nixpkgs.nixlore.dev> <68850.patch.a19182309643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68850#discussion_r326766170
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-slack/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "dylex";
> +    repo = "slack-libpurple";
> +    rev = "be97802c7fd0b611722d2f551756e2a2672f6084";
> +    sha256 = "0l6hwnnv6zzszxkk0a3nli88w5gijvlc9qgkkai0sb4v4c504y5v";
> +  };
> +

```suggestion
  nativeBulidInputs = [ 
    pkgconfig
  ];
```

^ above too
