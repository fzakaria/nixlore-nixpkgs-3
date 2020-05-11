From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Mon, 11 May 2020 19:04:59 +0000
Message-ID: <82603.c626897022@nixpkgs.nixlore.dev>
In-Reply-To: <82603@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#issuecomment-626897022
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm excited to see this PR (since I would rather be rid of Dropbear either way), it seems worth noting that the concrete itch mentioned (Ed25519 support) got covered by Dropbear prior to this getting merged: https://github.com/mkj/dropbear/pull/91
