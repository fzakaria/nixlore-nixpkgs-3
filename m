From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Tue, 26 Sep 2017 20:17:52 +0000
Message-ID: <29628.rc141171399@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.ab60729130c3@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.ab60729130c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r141171399
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/default-key.pub b/pkgs/build-support/vm/linuxkit-builder/default-key.pub
> @@ -0,0 +1 @@
> +ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCi0IEOV7nLjLaLtu7eRAJYMe2EeqS90KDozO3KzuRcvzlZ/DJkFHuLI0PutlWjDq/I2L7i76jm7DkpVuKW9k2CsFOYlM5/Nrg4YtEgFA7zOSI1Wry8jITvauF6sBFVYNaN9H6Aa80enB9+ysKsU3vamjQcs5USxU/g1PjxmgFMBqNeQ72hGUQJeIh+PaKG3O2r61VFe/XX7GTe+wdrAz7g5XNrzhMV9WdGVldanvtnHuz6UZ1s+/tqznEnMKzm2P2XCNdU4eafBsfJvnVT4FxR4rpRRkj5eVer5PouA03vuAb7Zx5ogdYfBeNQLGytMEbzUfMwKCop9i2rH4qKd+l5

Not sure if worth doing this, but you can derive a pubkey from a privkey with ssh-keygen, so it could save the amount of obscure cryptononsense in the repo.
