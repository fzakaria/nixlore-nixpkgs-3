From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Wed, 24 Feb 2021 03:49:57 +0000
Message-ID: <83149.c784731723@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-784731723
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 83149` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- imagemagick
- imagemagick7
- imagemagick7Big
- imagemagick7_light
- imagemagickBig
- imagemagick_light

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

imagemagick:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Magick++-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Magick-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/MagickCore-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/MagickWand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config -config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Wand-config'
substituteStream(): WARNING: pattern '/nix/store/vlggxvpr2zfv54q89fs429nqrhzlngb4-pkg-config-wrapper-0.29.2/bin/pkg-config' doesn't match anything in file '/nix/store/hlagxfv4360ykxvkvpf2vdml79qg0rf0-imagemagick-6.9.11-60-dev/bin/Wand-config'
```
Please check the offending substituteInPlace for typos or changes in source.
