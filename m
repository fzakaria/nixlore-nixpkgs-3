From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: init at 0.5.1
Date: Tue, 03 Jan 2017 23:16:35 +0000
Message-ID: <21605.rc94504301@nixpkgs.nixlore.dev>
In-Reply-To: <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
References: <21605@nixpkgs.nixlore.dev> <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21605#discussion_r94504301
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/stellar-core.nix b/pkgs/applications/altcoins/stellar-core.nix
> @@ -0,0 +1,48 @@
> [...]
> +    git add .
> +
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''
> +      Implements the Stellar Consensus Protocol, a federated consensus protocol

I don't think that the description is supposed to be a multiline string.
