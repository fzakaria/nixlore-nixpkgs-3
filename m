From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skip rebuilding VirtualBox?
Date: Wed, 17 Jan 2018 17:35:12 +0000
Message-ID: <33984.c358381606@nixpkgs.nixlore.dev>
In-Reply-To: <33984@nixpkgs.nixlore.dev>
References: <33984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33984#issuecomment-358381606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what channels are for. The binary cache should contain packages obtained via channels. You can combine packages from different channels, see https://nixos.wiki/wiki/FAQ#How_can_I_install_a_package_from_unstable_while_remaining_on_the_stable_channel.3F
