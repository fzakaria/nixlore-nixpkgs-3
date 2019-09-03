From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: init at 0.5.3
Date: Tue, 03 Sep 2019 00:07:00 +0000
Message-ID: <67960.rc320057507@nixpkgs.nixlore.dev>
In-Reply-To: <67960.rc320051390@nixpkgs.nixlore.dev>
References: <67960@nixpkgs.nixlore.dev> <67960.rc320051390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67960#discussion_r320057507
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastel-rs/default.nix b/pkgs/tools/misc/pastel-rs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  cargoSha256 = "05yvlm7z3zfn8qd8nb9zpch9xsfzidrpyrgg2vij3h3q095mdm66";
> +
> +  meta = with stdenv.lib; {
> +    description = "A rust command-line tool to generate, analyze, convert and manipulate colors";
> +    homepage = "https://github.com/sharkdp/pastel";
> +    license = with licenses; [ mit apache ];
> +    maintainers = [ maintainers.mtrsk ];

Can the addition to `maintainer-list.nix` be in a separate commit which happens before the current one and titled `maintainers: add wtrsk`
