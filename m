From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Mon, 24 Jun 2019 14:23:10 +0000
Message-ID: <63690.rc296748795@nixpkgs.nixlore.dev>
In-Reply-To: <63690.rc296500286@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.rc296500286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296748795
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +    owner = "meganz";
> +    repo = "MEGAsync";
> +    rev = "v${version}_Linux";
> +    sha256 = "0lc228q3s9xp78dxjn22g6anqlsy1hi7a6yfs4q3l6gyfc3qcxl2";
> +    fetchSubmodules = true;
> +  };
> +
> +  desktopItem = makeDesktopItem {

Using a provided one now.
