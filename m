From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts-chs: init at 1
Date: Fri, 10 Nov 2017 23:49:55 +0000
Message-ID: <31420.rc150361989@nixpkgs.nixlore.dev>
In-Reply-To: <31420.patch.55ec8e18818a@nixpkgs.nixlore.dev>
References: <31420@nixpkgs.nixlore.dev> <31420.patch.55ec8e18818a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31420#discussion_r150361989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vista-fonts-chs/default.nix b/pkgs/data/fonts/vista-fonts-chs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  sha256 = "1zwrgck84k80gpg7493jdnxnv9ajxk5c7qndinnmqydnrw239zbw";
> +
> +  meta = {
> +    description = "TrueType fonts from Microsoft Windows Vista For Simplified Chinese (Microsoft YaHei)";
> +    homepage = https://www.microsoft.com/typography/fonts/family.aspx?FID=350;
> +    binaryDistribution = false; # haven't read the EULA, but we probably can't redistribute these files, so...

this is already covered, when `unfree` is set as license.
