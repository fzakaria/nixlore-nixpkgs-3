From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 16:29:03 +0000
Message-ID: <75435.rc426279635@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426279635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpam-wrapper/default.nix b/pkgs/development/libraries/libpam-wrapper/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Wrapper for testing PAM modules";
> +    homepage = "https://cwrap.org/pam_wrapper.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.elyhaka ];
> +    platforms = platforms.linux;
> +  };
> +}

Missing `\n`.
