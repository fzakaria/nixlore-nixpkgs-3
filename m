From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Tue, 22 Dec 2015 01:32:44 +0000
Message-ID: <11863.c166474252@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-166474252
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak if you just add `frameworks.CoreServices` as a `builtInputs` entry, I'd guess it'll work.
