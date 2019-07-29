From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: init at 0.0.1
Date: Mon, 29 Jul 2019 23:46:28 +0000
Message-ID: <65362.r268095405@nixpkgs.nixlore.dev>
In-Reply-To: <65362@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362#pullrequestreview-268095405
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to call this package in `all-packages.nix`.

Additonally, can you match the code style of https://github.com/NixOS/nixpkgs/commit/ddee3c8a7b6fe716dc66417d88d348463be0cfdd and *Inputs?

Currently the dependencies are declared improperly, and we shouldn't have to reference anything under the `gnome3` attribute.
