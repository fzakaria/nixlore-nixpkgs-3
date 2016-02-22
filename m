From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: Accept numbers for ttyNumber, closes #3608
Date: Mon, 22 Feb 2016 00:50:20 +0000
Message-ID: <13355.c186954535@nixpkgs.nixlore.dev>
In-Reply-To: <13355@nixpkgs.nixlore.dev>
References: <13355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13355#issuecomment-186954535
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The right type (int) for the `services.nixosManual.ttyNumber` option should be added in nixos/modules/services/misc/nixos-manual.nix. Afer that this PR is good to merge from my side.

You can test this by enabling `services.nixosManual.showManual` which should display the manual in the tty you configured. This is AFAIK only used by the Live CD.
