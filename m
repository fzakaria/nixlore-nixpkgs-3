From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusee-interface-tk: init at 1.0.0
Date: Sun, 02 Feb 2020 10:26:20 +0000
Message-ID: <79082.rc373834896@nixpkgs.nixlore.dev>
In-Reply-To: <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev> <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082#discussion_r373834896
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fusee-interface-tk/default.nix b/pkgs/applications/misc/fusee-interface-tk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; { 
> +    homepage = "https://github.com/nh-server/fusee-interfacee-tk";
> +    description = "A tool to send .bin files to a Nintendo Switch in RCM mode";
> +    longDescription = "A mod of falquinhos Fusée Launcher for use with Nintendo Homebrew Switch Guide. It also adds the ability to mount SD while in RCM. 
> +    Must be run as sudo.";
> +    maintainers = [ applications.misc.kristian-brucaj ];

```suggestion
    maintainers = with maintainers; [ kristian-brucaj ];
```
