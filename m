From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Thu, 02 Nov 2017 04:25:59 +0000
Message-ID: <22211.c341314491@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341314491
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it applies to your case, but I solved resizing the root partition using a nixos-rebuild and reboot with the following configuration.nix: https://github.com/knedlsepp/knedlsepp.at/commit/7348c064f75c94567ab0e8c9a1e65844984f5fe4
