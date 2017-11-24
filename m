From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail: init at android-8.0.0_r34
Date: Fri, 24 Nov 2017 19:52:19 +0000
Message-ID: <32010.rc153021690@nixpkgs.nixlore.dev>
In-Reply-To: <32010.patch.cb05c04f4e9b@nixpkgs.nixlore.dev>
References: <32010@nixpkgs.nixlore.dev> <32010.patch.cb05c04f4e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32010#discussion_r153021690
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/minijail/default.nix b/pkgs/tools/system/minijail/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = https://android.googlesource.com/platform/external/minijail/;
> +    description = "Sandboxing library and application using Linux namespaces and capabilities";
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = with stdenv.lib.maintainers; [pcarrier];
> +    platforms = stdenv.lib.platforms.linux;

The assert above is handled by here.
