From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dua: init at 2.1.5
Date: Mon, 01 Jul 2019 11:33:00 +0000
Message-ID: <63656.rc298999908@nixpkgs.nixlore.dev>
In-Reply-To: <63656.patch.b8b0dac23c06@nixpkgs.nixlore.dev>
References: <63656@nixpkgs.nixlore.dev> <63656.patch.b8b0dac23c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63656#discussion_r298999908
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoSha256 = "18r9b41ir7y4pdznk5w93923c1pagkw5g2gh7206k0zyv2119j29";
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  meta = with lib; {
> +    description = "A tool to conveniently learn about the disk usage of directories, fast!";
> +    homepage = https://github.com/Byron/dua-cli;
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ killercup ];

Please create a separate commit adding yourself to the maintainers list file.
