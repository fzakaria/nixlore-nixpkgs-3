From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypcap: init at 1.1.6
Date: Sun, 08 Oct 2017 19:14:38 +0000
Message-ID: <30226.rc143363663@nixpkgs.nixlore.dev>
In-Reply-To: <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
References: <30226@nixpkgs.nixlore.dev> <30226.patch.71ee4751e447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30226#discussion_r143363663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17594,6 +17594,49 @@ in {
> [...]
> +                 glob.glob('/Applications/Xcode.app/Contents/Developer/Platforms/' +
> +                           'MacOSX.platform/Developer/SDKs/*')
> +        '')
> +    ];
> +
> +    buildInputs = [ pkgs.libpcap ];
> +
> +    doCheck = false;

Why? Include a comment.
