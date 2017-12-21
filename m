From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop cursor blinking in gnome-terminal
Date: Thu, 21 Dec 2017 20:51:39 +0000
Message-ID: <32892.c353454801@nixpkgs.nixlore.dev>
In-Reply-To: <32892@nixpkgs.nixlore.dev>
References: <32892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32892#issuecomment-353454801
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`command-not-found` gets its data from https://github.com/NixOS/nixpkgs/blob/9df79de1a115920bd96a7d4e66bc3782865c8146/nixos/modules/programs/command-not-found/command-not-found.nix#L38

Not sure why dev output is not indexed but we should probably move the `gsettings` file to `binOuput`.
