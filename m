From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Thu, 18 Jun 2020 23:03:43 +0000
Message-ID: <80956.c646347614@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-646347614
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to take a swing at packaging version 2 of this CLI and get it merged into `master`. It would be my first real contribution to this repo.

As [v2 is not backwards compatible with v1](https://docs.aws.amazon.com/cli/latest/userguide/cliv2-migration.html) should the version 2 of the cli be packaged separate from the [existing `awscli`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/awscli/default.nix)?

I can foresee issues if we just bump the existing package to v2 all kinds of existing scripts and automatons _could_ break.
