From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roccat Ryos Keyboard not Working During Early Boot
Date: Sun, 02 Apr 2017 09:26:41 +0000
Message-ID: <24557.c290975061@nixpkgs.nixlore.dev>
In-Reply-To: <24557@nixpkgs.nixlore.dev>
References: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557#issuecomment-290975061
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to extend the code in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-generate-config.pl to make `nixos-generate-config` add it to `hardware-configuration.nix`.
