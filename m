From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csmith: init at 2.3.0, pull in Sys::CPU as dependency.
Date: Mon, 03 Jul 2017 19:47:34 +0000
Message-ID: <27095.rc125349279@nixpkgs.nixlore.dev>
In-Reply-To: <27095.rc125348350@nixpkgs.nixlore.dev>
References: <27095@nixpkgs.nixlore.dev> <27095.rc125348350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27095#discussion_r125349279
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/csmith/default.nix b/pkgs/development/tools/misc/csmith/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A random generator of C programs";
> +    homepage = "https://embed.cs.utah.edu/csmith";
> +    # Officially, the license is this: https://github.com/csmith-project/csmith/blob/master/COPYING
> +    license = licenses.bsd;

Interesting, well regardless I should've checked :).  But I'll see what it's doing to test things that I'm not! :+1:
