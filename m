From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: Add support for scaleable menu fonts
Date: Sat, 10 Jun 2017 10:44:25 +0000
Message-ID: <26227.r43295389@nixpkgs.nixlore.dev>
In-Reply-To: <26227@nixpkgs.nixlore.dev>
References: <26227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26227#pullrequestreview-43295389
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works like a charm here! Thanks!

Tested with:

    boot.loader.grub.font = "${pkgs.hack-font}/share/fonts/hack/Hack-Regular.ttf";
    boot.loader.grub.fontSize = 32;

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
