From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Tue, 07 May 2019 00:32:57 +0000
Message-ID: <60417.rc281424970@nixpkgs.nixlore.dev>
In-Reply-To: <60417.patch.1c10c6891975@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev> <60417.patch.1c10c6891975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#discussion_r281424970
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termshark/default.nix b/pkgs/tools/networking/termshark/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, makeWrapper, buildGoModule, wireshark-cli }:
> +
> +buildGoModule rec {
> +  name = "${pname}-${version}";

```suggestion
```

Final nitpick :)
