From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: init at 1.5.4pre
Date: Fri, 14 Jul 2017 07:13:10 +0000
Message-ID: <27376.rc127397923@nixpkgs.nixlore.dev>
In-Reply-To: <27376.patch.9111b533257d@nixpkgs.nixlore.dev>
References: <27376@nixpkgs.nixlore.dev> <27376.patch.9111b533257d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27376#discussion_r127397923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +  nativeBuildInputs = [autoreconfHook];
> +  buildInputs = [darwin.apple_sdk.frameworks.ApplicationServices];
> +  configureFlags = ["--with-macosx-sdk=/homeless-shelter"];
> +  meta = with lib; {
> +    description = "A command-line tool to select default applications for document types and URL schemes on Mac OS X";
> +    longDescription = ''
> +duti is a command-line utility capable of setting default applications for

indentation.
