From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Thu, 22 Aug 2019 19:08:13 +0000
Message-ID: <67226.rc316840933@nixpkgs.nixlore.dev>
In-Reply-To: <67226.patch.6e1acb024ce5@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev> <67226.patch.6e1acb024ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#discussion_r316840933
X-GitHub-Login: mmahut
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

Can you please add ``description``?
