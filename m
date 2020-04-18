From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.4.1 -> 2.0.3
Date: Sat, 18 Apr 2020 18:48:06 +0000
Message-ID: <85501.c615924970@nixpkgs.nixlore.dev>
In-Reply-To: <85501@nixpkgs.nixlore.dev>
References: <85501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85501#issuecomment-615924970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are different opinions on this. Some people prefer `buildGoModule` for beeing simpler to update. Other prefer `buildGoPackage` because sources are deduplicate across different packages in nix in the binary cache.
