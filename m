From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: use qt5's mkDerivation
Date: Fri, 09 Aug 2019 14:26:38 +0000
Message-ID: <65785.r273172429@nixpkgs.nixlore.dev>
In-Reply-To: <65785@nixpkgs.nixlore.dev>
References: <65785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65785#pullrequestreview-273172429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and executes, verified that the binary was wrapped.

In the force push I removed an un-referenced `makeWrapper`.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
