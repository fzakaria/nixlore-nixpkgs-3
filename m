From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangled-knot: init at 1.20.2
Date: Sat, 19 Dec 2026 16:45:28 +0000
Message-ID: <604695.rc4988858055@nixpkgs.nixlore.dev>
In-Reply-To: <604695.patch.2f167fb31b59@nixpkgs.nixlore.dev>
References: <604695@nixpkgs.nixlore.dev> <604695.patch.2f167fb31b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604695#discussion_r4988858055
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sqlite
> +  ];
> +
> +  doCheck = false; # currently hits rustc recursion limits
> +
> +  meta = {
> +    description = "Git server for the federated ATProto forge Tangled";
> +    homepage = "https://tangled.org/tangled.org/core/tree/master/knot2";

No change log
