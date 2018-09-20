From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: init at 10.0.1
Date: Thu, 20 Sep 2018 07:55:59 +0000
Message-ID: <46924.rc219066776@nixpkgs.nixlore.dev>
In-Reply-To: <46924.patch.97f3a2e7b87e@nixpkgs.nixlore.dev>
References: <46924@nixpkgs.nixlore.dev> <46924.patch.97f3a2e7b87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46924#discussion_r219066776
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -0,0 +1,24 @@
> +# with import <nixpkgs>{};

Remove this comment
