From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc doesn't work
Date: Thu, 14 Mar 2019 23:54:26 +0000
Message-ID: <57214.c473108674@nixpkgs.nixlore.dev>
In-Reply-To: <57214@nixpkgs.nixlore.dev>
References: <57214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57214#issuecomment-473108674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/55994, https://github.com/NixOS/nixpkgs/issues/30551, https://github.com/NixOS/nixpkgs/issues/37864 and others

Make sure you are not mixing different versions of Qt in your apps installed through `configuration.nix` and `nix-env`.
