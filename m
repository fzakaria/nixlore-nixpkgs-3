From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager segfaults after nixos-rebuild switch
Date: Wed, 05 Apr 2017 00:36:43 +0000
Message-ID: <24564.c291691368@nixpkgs.nixlore.dev>
In-Reply-To: <24564@nixpkgs.nixlore.dev>
References: <24564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24564#issuecomment-291691368
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens with both the 17.03 tag and the 17.03 channel.

Looks like cherry-picking the above commit as a patch for our network-manager lets it work correctly, btw.
