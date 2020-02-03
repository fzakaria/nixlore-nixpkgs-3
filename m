From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusee-interfacee-tk: init at V1.0.0
Date: Mon, 03 Feb 2020 22:59:24 +0000
Message-ID: <79137.rc374390047@nixpkgs.nixlore.dev>
In-Reply-To: <79137.patch.87adf9a70226@nixpkgs.nixlore.dev>
References: <79137@nixpkgs.nixlore.dev> <79137.patch.87adf9a70226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79137#discussion_r374390047
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6680,6 +6682,8 @@ in
>  
>    Sylk = callPackage ../applications/networking/Sylk {};
>  
> +  otter-browser = qt5.callPackage ../applications/networking/browsers/otter {};

otter-browser?
