From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Tue, 26 Sep 2017 20:18:27 +0000
Message-ID: <29628.rc141171560@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.ab60729130c3@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.ab60729130c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r141171560
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/default-key b/pkgs/build-support/vm/linuxkit-builder/default-key
> @@ -0,0 +1,27 @@
> +-----BEGIN RSA PRIVATE KEY-----

Maybe give this a scarier name or a comment at the top, explaining where this is used and why you shouldn't be freaking out about a private key in the repo.
