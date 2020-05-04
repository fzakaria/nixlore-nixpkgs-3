From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: use $out instead of $bin with buildGoPackage
Date: Mon, 04 May 2020 06:35:45 +0000
Message-ID: <86445.c623284587@nixpkgs.nixlore.dev>
In-Reply-To: <86445@nixpkgs.nixlore.dev>
References: <86445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86445#issuecomment-623284587
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switching to `buildGoModule` would solve the problem too, right?

This would still be necessary with `buildGoModule`.
