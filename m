From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: Fix gpgsm linking for gnupg 2.1.14
Date: Mon, 15 Aug 2016 09:30:46 +0000
Message-ID: <17642.c239763204@nixpkgs.nixlore.dev>
In-Reply-To: <17642@nixpkgs.nixlore.dev>
References: <17642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17642#issuecomment-239763204
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svend seems to work fine. The only thing I'd like to see is a comment explaining when to get rid of the patch, so that when someone updates the package the patch won't stick around forever. Can you just add a little comment to that effect above the `patches` attribute?
