From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: make source hash reproducible
Date: Wed, 16 Dec 2026 19:16:17 +0000
Message-ID: <603264.rc4951728520@nixpkgs.nixlore.dev>
In-Reply-To: <603264.patch.1b1bf5679dce@nixpkgs.nixlore.dev>
References: <603264@nixpkgs.nixlore.dev> <603264.patch.1b1bf5679dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603264#discussion_r4951728520
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216191617.XWKa2lLR--c_4g-ZZLIZXjs75uveZA2tmh4XGZxTZWQ@z>

> diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
> @@ -57,7 +57,6 @@
>  let
>    isAppBundle = withQt && stdenv.hostPlatform.isDarwin;
>  in
> -

This is unrelated noise, please remove.
