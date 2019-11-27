From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 15:30:18 +0000
Message-ID: <73989.c559135544@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-559135544
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should keyutils be part of the default systemPackages?

If it's only needed for kerberos I would say to install it behind a guard like `krb5.enable`.
