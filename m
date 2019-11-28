From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: 2019.3.46 -> 2019.4.1
Date: Thu, 28 Nov 2019 11:02:50 +0000
Message-ID: <73974.rc351719807@nixpkgs.nixlore.dev>
In-Reply-To: <73974.patch.4773059270dc@nixpkgs.nixlore.dev>
References: <73974@nixpkgs.nixlore.dev> <73974.patch.4773059270dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73974#discussion_r351719807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,29 @@
> [...]
> -
> -    cat <<EOF > $out/bin/sourcetrail
> -    #! ${stdenv.shell} -e
> -
> -    # XXX: Sourcetrail somehow copies the initial config files into the home
> -    # directory without write permissions. We currently just copy them
> -    # ourselves to work around this problem.
> -    setup_config() {

Is this no longer a problem?
