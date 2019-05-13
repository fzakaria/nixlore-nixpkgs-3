From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfxr: init at 1.2.1
Date: Mon, 13 May 2019 20:29:20 +0000
Message-ID: <61464.rc283522503@nixpkgs.nixlore.dev>
In-Reply-To: <61464.patch.5f253add0159@nixpkgs.nixlore.dev>
References: <61464@nixpkgs.nixlore.dev> <61464.patch.5f253add0159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61464#discussion_r283522503
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19859,6 +19859,8 @@ in
>  
>    setbfree = callPackage ../applications/audio/setbfree { };
>  
> +  sfxr = libsForQt5.callPackage ../applications/audio/sfxr { };

Why do you use `libsForQt5.callPackage`?
