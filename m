From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Wed, 07 Aug 2019 08:12:34 +0000
Message-ID: <45392.c518991308@nixpkgs.nixlore.dev>
In-Reply-To: <45392@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#issuecomment-518991308
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #64040 introduces wireguard related options as well as this PR, but there are some differences.
- This PR converts the options config.networking.wireguard to networkd options, this part could be removed as it conflicts with some committed changes.
- It supports multiple peers per interface (as far as I can tell not the new PR).
