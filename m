From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Wed, 29 Mar 2017 00:47:10 +0000
Message-ID: <22098.rc108571398@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108561465@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108561465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108571398
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,264 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "The Swift Programming Language";
> +    homepage = "https://github.com/apple/swift";
> +    maintainers = with maintainers; [ jb55 dtzWill ];
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Okay I can look into it but this PR is definitely good to merge even without macOS
