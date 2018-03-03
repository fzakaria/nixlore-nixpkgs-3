From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Sat, 03 Mar 2018 16:20:01 +0000
Message-ID: <36215.rc172021343@nixpkgs.nixlore.dev>
In-Reply-To: <36215.rc171949243@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.rc171949243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r172021343
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    paramiko
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/jbardin/scp.py;
> +    description = "scp module for paramiko";

The name of scp seems to be lowercase `scp`, not capitalised even at the beginning of a sentence, at least in its manpage. I think this seems a reasonable place not to apply the rule blindly.
