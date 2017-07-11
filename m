From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: init at 1.3.4
Date: Tue, 11 Jul 2017 17:05:54 +0000
Message-ID: <27306.rc126750306@nixpkgs.nixlore.dev>
In-Reply-To: <27306.patch.0f9b6b97efb8@nixpkgs.nixlore.dev>
References: <27306@nixpkgs.nixlore.dev> <27306.patch.0f9b6b97efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27306#discussion_r126750306
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/opendht/default.nix b/pkgs/tools/security/opendht/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A C++11 Kademlia distributed hash table implementation";
> +    homepage = https://github.com/savoirfairelinux/opendht;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ taeer olynch ];

There is no `olynch` in `lib/maintainers.nix`.
