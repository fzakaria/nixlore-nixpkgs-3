From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos containers: containers/*/var/empty not removable, even by root
Date: Mon, 17 Jun 2019 14:32:16 +0000
Message-ID: <63028.c502708000@nixpkgs.nixlore.dev>
In-Reply-To: <63028@nixpkgs.nixlore.dev>
References: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028#issuecomment-502708000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it already does: https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/pkgs/tools/virtualization/nixos-container/nixos-container.pl#L293
