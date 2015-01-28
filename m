From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we make "mtr" use a setuid wrapper?
Date: Wed, 28 Jan 2015 21:40:16 +0000
Message-ID: <6034.c71921941@nixpkgs.nixlore.dev>
In-Reply-To: <6034@nixpkgs.nixlore.dev>
References: <6034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6034#issuecomment-71921941
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could refactor nixos/modules/security/setuid-wrappers.nix to get that support outside of NixOS, but  the wrappers would have to be stored outside /nix/store
