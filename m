From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: init at unstable-2019-07-28
Date: Mon, 05 Aug 2019 10:34:58 +0000
Message-ID: <65567.rc310539984@nixpkgs.nixlore.dev>
In-Reply-To: <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
References: <65567@nixpkgs.nixlore.dev> <65567.patch.983c30f5ab3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65567#discussion_r310539984
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/diasurgical/devilutionX";
> +    description = "Diablo build for modern operating systems";
> +    license = licenses.unlicense;
> +    maintainers = [ maintainers.karolchmist ];
> +    platforms = platforms.linux;

I'm guessing getting this to run on the other platforms supported might not be trivial and you don't have the software to do so?
