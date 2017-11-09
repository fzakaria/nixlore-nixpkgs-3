From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebook2cw: init at 0.8.2
Date: Thu, 09 Nov 2017 14:04:25 +0000
Message-ID: <31416.rc149969145@nixpkgs.nixlore.dev>
In-Reply-To: <31416.rc149956664@nixpkgs.nixlore.dev>
References: <31416@nixpkgs.nixlore.dev> <31416.rc149956664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31416#discussion_r149969145
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ebook2cw/default.nix b/pkgs/applications/misc/ebook2cw/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +#  src = fetchsvn {
> +#    url = "http://svn.fkurz.net/ebook2cw/tags/${name}/";
> +#    sha256 = "0n2p1i8cnnl2y3cdw8knx1vvs39sid45fr59p6f4vrprmb37l9yq";
> +#  };
> +
> +  buildInputs = [ lame libvorbis ];
> +
> +  patchPhase = "patch -p0 < ${./configfile.patch}";

👍
