From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Tue, 01 Apr 2014 07:03:55 +0000
Message-ID: <2050.c39176380@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-39176380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I would add something like `<include ignore_missing="yes">/etc/fonts-nix</include>` to that hardcoded file, which would e.g. allow to add infinality-specific config by a switch in `configuration.nix`. Moreover, people can set `FONTCONFIG_FILE` or `FONTCONFIG_PATH`, e.g. by a wrapper.
