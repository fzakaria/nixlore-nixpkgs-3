From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Thu, 16 Apr 2020 03:41:41 +0000
Message-ID: <85345.c614398377@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-614398377
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to add it to the apparmor profile here:

https://github.com/NixOS/nixpkgs/blob/ae94e8923240f7ff7e82abf4783ef4318b8c4464/nixos/modules/security/apparmor-suid.nix
