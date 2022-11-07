From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 07 Nov 2022 23:20:05 +0000
Message-ID: <61253.rc1015992297@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.91f21c608b95@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.91f21c608b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r1015992297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      ln -s "${srcs.resnet50}" "$out/${srcs.resnet50.name}"
> +      ln -s "${srcs.resnet101}" "$out/${srcs.resnet101.name}"
> +      ln -s "${srcs.resnet152}" "$out/${srcs.resnet152.name}"
> +    '';
> +    meta = with stdenvNoCC.lib; {
> +      description = "Pretrained weights for ResNet";
> +      longDescription = ''
> +        Deep residual networks, or ResNets for short, provided the breakthrough idea of identity mappings in order to enable training of very deep convolutional neural networks on ImageNet. See: Deep Residual Learning for Image Recognition by Kaiming He, Xiangyu Zhang, Shaoqing Ren, and Jian Sun, Dec 2015.

```suggestion
        Deep residual networks, or ResNets for short, provided the breakthrough idea of identity mappings in order to enable training of very deep convolutional neural networks on ImageNet.
        See: Deep Residual Learning for Image Recognition by Kaiming He, Xiangyu Zhang, Shaoqing Ren, and Jian Sun, Dec 2015.
```
