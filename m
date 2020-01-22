From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Wed, 22 Jan 2020 13:23:13 +0000
Message-ID: <35362.c577179244@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-577179244
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been struggling with this issue once again, till I realized I forgot to `nix-channel --update` after adding the channel.
