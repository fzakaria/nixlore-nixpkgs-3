From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: add ninja to propagatedNativeBuildInputs
Date: Tue, 09 Jan 2018 05:42:50 +0000
Message-ID: <33632.c356186449@nixpkgs.nixlore.dev>
In-Reply-To: <33632@nixpkgs.nixlore.dev>
References: <33632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33632#issuecomment-356186449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson can, in theory, use other builders than Ninja. This is not very useful in nixpkgs but I can imagine someone on Darwin installing meson through nix and then using it with Xcode.
