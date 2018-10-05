From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trezor GPG agent
Date: Fri, 05 Oct 2018 16:26:55 +0000
Message-ID: <47891.rc223066298@nixpkgs.nixlore.dev>
In-Reply-To: <47891.rc222924850@nixpkgs.nixlore.dev>
References: <47891@nixpkgs.nixlore.dev> <47891.rc222924850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47891#discussion_r223066298
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/trezor-agent/default.nix b/pkgs/tools/security/trezor-agent/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ pinentry ]}
> +  '';
> +
> +  meta = with stdenv; {
> +    description = "Using Trezor as hardware SSH agent";
> +    homepage = https://github.com/romanz/trezor-agent;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jb55 np ];

oops, for some reason this works for me. very strange. will fix.
