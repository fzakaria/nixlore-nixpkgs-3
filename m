From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: init at bff92c4
Date: Thu, 19 Oct 2017 12:38:44 +0000
Message-ID: <30559.rc145686288@nixpkgs.nixlore.dev>
In-Reply-To: <30559.rc145585371@nixpkgs.nixlore.dev>
References: <30559@nixpkgs.nixlore.dev> <30559.rc145585371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30559#discussion_r145686288
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dump1090/default.nix b/pkgs/applications/misc/dump1090/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple Mode S decoder for RTLSDR devices";
> +    homepage = https://github.com/MalcolmRobb/dump1090;
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +  };

Is this the maintainer of dump1090 itself, or is this the maintainer of the dump1090 package derivation?
