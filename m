From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 19:33:10 +0000
Message-ID: <18443.c245713621@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443#issuecomment-245713621
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either override the `randomEncryption` option with false or note users to set their passphrases if they want hibernation.
