From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03 dropbear initrd not seeing keys
Date: Tue, 23 Aug 2016 04:35:56 +0000
Message-ID: <17927.c241624653@nixpkgs.nixlore.dev>
In-Reply-To: <17927@nixpkgs.nixlore.dev>
References: <17927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17927#issuecomment-241624653
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you specify the key paths without quoting things, it will copy the keys into /nix/store and treat them as normal dependencies
