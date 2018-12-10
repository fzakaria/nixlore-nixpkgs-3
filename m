From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: install zsh completions
Date: Mon, 10 Dec 2018 21:50:05 +0000
Message-ID: <51712.rc240393776@nixpkgs.nixlore.dev>
In-Reply-To: <51712.patch.3ce8b3cb3b65@nixpkgs.nixlore.dev>
References: <51712@nixpkgs.nixlore.dev> <51712.patch.3ce8b3cb3b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51712#discussion_r240393776
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -50,7 +50,8 @@ in python2Packages.buildPythonApplication {
>        chmod u+x $out/share/cgi-bin/hgweb.cgi
>  
>        # install bash completion

And refresh that comment to `install shell completions` or `install bash/zsh completions`
