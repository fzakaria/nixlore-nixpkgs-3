From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Sat, 24 Aug 2019 21:45:27 +0000
Message-ID: <67226.rc317375236@nixpkgs.nixlore.dev>
In-Reply-To: <67226.rc316840933@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev> <67226.rc316840933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#discussion_r317375236
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -D -m 0555 build/Release/swiftformat $out/bin/swiftformat
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nicklockwood/SwiftFormat";

Fixed now. Thanks for catching that.
