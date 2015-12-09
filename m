From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 18:05:41 +0000
Message-ID: <11530.c163342558@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163342558
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed by https://github.com/NixOS/nixpkgs/commit/67c109efe57012d41ad673e48f040be6a8e9977f

It was caused by a PR which had been merged without testing w.r.t. my recent changes. Please test, just in case.
