From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Thu, 02 May 2019 04:38:42 +0000
Message-ID: <60664.rc280287449@nixpkgs.nixlore.dev>
In-Reply-To: <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.patch.a1f6aacba022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r280287449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-02.nix b/pkgs/tools/security/ghidra/doc/tests/gui-02.nix
> @@ -0,0 +1,35 @@
> +# Expected result:
> +# Some trace output, the build, and then
> +#   Listening for transport dt_socket at address: 18001
> +
> +let pkgs = import <nixpkgs> {}; in

same as above.
