From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Tue, 04 Apr 2023 05:38:40 +0000
Message-ID: <66716.c1495374092@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-1495374092
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't macOS specific, as noted in https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-908761503, and I can confirm we've seen this issue too when using nix as a package manager on ubuntu. How does NixOS handle this? Or are pure nix shells used much more rarely on NixOS, so this hasn't surfaced?
