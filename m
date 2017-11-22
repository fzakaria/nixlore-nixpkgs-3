From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 3.3.0 -> 3.3.1
Date: Wed, 22 Nov 2017 10:51:54 +0000
Message-ID: <30946.c346314810@nixpkgs.nixlore.dev>
In-Reply-To: <30946@nixpkgs.nixlore.dev>
References: <30946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30946#issuecomment-346314810
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I agree in general. For the next release I will try to see if we can use NixOS's `protobuf` again and also if I can re-enable the currently [broken](https://github.com/NixOS/nixpkgs/blob/929d3d43e2252299a790cd9e53f7154db8848bd6/pkgs/development/libraries/opencv/3.x.nix#L208): `cnn_3dobj` and `dnn_modern` modules.
