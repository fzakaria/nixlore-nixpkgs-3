From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: init at 2.3.0
Date: Mon, 21 Jan 2019 18:29:43 +0000
Message-ID: <54434.rc249546894@nixpkgs.nixlore.dev>
In-Reply-To: <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
References: <54434@nixpkgs.nixlore.dev> <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54434#discussion_r249546894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      IOstringy
> +      FilesysDf
> +      ImageSane
> +      Gtk2ExSimpleList
> +      Gtk2ExPodViewer
> +    ]);
> +
> +  propagatedBuildInputs = [ libtiff ];

The WIP script from the issue has `enableParallelBuilding`, any reason why it wouldn't work here as well?
