From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update the flatpak-builder package for YAML support
Date: Fri, 03 Aug 2018 23:28:06 +0000
Message-ID: <43595.c410400773@nixpkgs.nixlore.dev>
In-Reply-To: <43595@nixpkgs.nixlore.dev>
References: <43595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43595#issuecomment-410400773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you clone the nixpkgs repo, you can edit the files and then run `nix-build -A flatpak-builder` in the directory. That will produce a result directory with the updated package.
