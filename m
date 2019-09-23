From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Mon, 23 Sep 2019 07:00:29 +0000
Message-ID: <67932.rc326968209@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.1aeb93d55dad@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.1aeb93d55dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r326968209
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
> @@ -16,21 +19,26 @@ mkDerivation rec {
>      sha256 = "1n9n07md23ny6asyw0xpih37vlwzp7vawbkprl7a1bqwfa0si3g0";
>    };
>  
> +  patches = [ ./keygen.sh.patch ];

Can you send this patch upstream as well?
