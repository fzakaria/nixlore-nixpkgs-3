From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adds nodejs_latest packages
Date: Tue, 21 May 2019 22:30:46 +0000
Message-ID: <61838.rc286249947@nixpkgs.nixlore.dev>
In-Reply-To: <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
References: <61838@nixpkgs.nixlore.dev> <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838#discussion_r286249947
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4184,6 +4184,13 @@ in
>      enableNpm = false;
>      openssl = openssl_1_1;
>    };

Could also add a comment above that this should be updated on new release
