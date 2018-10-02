From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Tue, 02 Oct 2018 17:39:32 +0000
Message-ID: <47663.rc222046059@nixpkgs.nixlore.dev>
In-Reply-To: <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev> <47663.patch.419ea86540a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#discussion_r222046059
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7,17 +7,32 @@
> [...]
> +  To get the required PGP/GPG values, add the following to your `~/.gnupg/gpg.conf`:
> +  ```
> +  keyid-format 0xlong
> +  with-fingerprint
> +  ```
> +  and then run `gpg -k`.
> +
> +  !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a singe source of truth.

Is there a way to check keys against the github API?
