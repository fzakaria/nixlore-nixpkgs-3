From: "eugenezastrogin" <eugenezastrogin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docui: init at 1.0.3
Date: Wed, 01 May 2019 16:19:05 +0000
Message-ID: <60616.rc280124244@nixpkgs.nixlore.dev>
In-Reply-To: <60616.rc280094427@nixpkgs.nixlore.dev>
References: <60616@nixpkgs.nixlore.dev> <60616.rc280094427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60616#discussion_r280124244
X-GitHub-Login: eugenezastrogin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docui/default.nix b/pkgs/tools/misc/docui/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "TUI Client for Docker";
> +    homepage = https://github.com/skanehira/docui;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.aethelz ];
> +    platforms = platforms.linux;
> +  };
> +}

Okay, thank you!

I'm a bit confused by contributions guidelines though. In nixos manual it says that maintainers field is optional, CONTRIBUTING.md.on the other hand says that:

**meta.maintainers must be set.**

So can I just leave out this field or not for now?
