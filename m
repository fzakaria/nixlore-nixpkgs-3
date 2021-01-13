From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 14:50:41 +0000
Message-ID: <78430.c759498017@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759498017
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened #109280 to discuss some of the implications resulting from this breaking change (see "Open/unresolved issues to consider" and "Potential improvements"). I'm not sure how many users this will affect but just in case I started to collect some ideas how we could try to help with the transition (updating `configuration.nix`) or make it easier to keep using custom kernel configurations. Feel free to add your thoughts.
