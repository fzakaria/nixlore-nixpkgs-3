From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dhallPackages and add current Prelude
Date: Sun, 04 Nov 2018 09:54:07 +0000
Message-ID: <49116.c435652516@nixpkgs.nixlore.dev>
In-Reply-To: <49116@nixpkgs.nixlore.dev>
References: <49116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49116#issuecomment-435652516
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like in most cases people will use Dhall's built-in import system to retrieve Dhall packages rather than Nix

Hm, that is true. One pro I can see with putting them into nix is that nix could “pre-compile” a dhall cache for everything in `dhallPackages`.
