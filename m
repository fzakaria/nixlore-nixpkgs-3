From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: cycle in store involving fontconfig
Date: Sat, 05 Dec 2015 02:09:36 +0000
Message-ID: <11405.c162131131@nixpkgs.nixlore.dev>
In-Reply-To: <11405@nixpkgs.nixlore.dev>
References: <11405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11405#issuecomment-162131131
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat if they occurred in every multiple-output derivation, sure, but I'd like to have defaults with multiple outputs and not have things fail if they happen to depend on each other.
