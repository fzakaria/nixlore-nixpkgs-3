From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Sun, 03 Mar 2019 12:09:02 +0000
Message-ID: <49802.rc261864265@nixpkgs.nixlore.dev>
In-Reply-To: <49802.patch.978f25cabf60@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.patch.978f25cabf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r261864265
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      prometheus2 = 315;

One user for both prometheus instances would be enough. Especially because we are going to remove prometheus1 soon.
