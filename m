From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat-utils: init at 1.9
Date: Mon, 27 May 2019 11:08:28 +0000
Message-ID: <62098.rc287747482@nixpkgs.nixlore.dev>
In-Reply-To: <62098.rc287717538@nixpkgs.nixlore.dev>
References: <62098@nixpkgs.nixlore.dev> <62098.rc287717538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62098#discussion_r287747482
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashcat-utils/default.nix b/pkgs/tools/security/hashcat-utils/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "hashcat-utils";
> +    rev = "v${version}";
> +    sha256 = "0wgc6wv7i6cs95rgzzx3zqm14xxbjyajvcqylz8w97d8kk4x4wjr";
> +  };
> +
> +  sourceRoot = "source/src";
> +
> +  installPhase = ''

> This also install the perl script tools.

I did not even notice them :see_no_evil: Thanks for pointing that (and the other things) out!

> Also: do we want to keep the extension .bin and .pl for each command?

Some people apparently use them with extension, others without. I am inclined to keep the extensions as the hashcat wiki ( https://hashcat.net/wiki/doku.php?id=hashcat_utils#cap2hccapx ) shows them that way.
