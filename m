From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conan doesn't build since it was updated to 1.6.0
Date: Mon, 21 Jan 2019 08:10:03 +0000
Message-ID: <45395.c455982164@nixpkgs.nixlore.dev>
In-Reply-To: <45395@nixpkgs.nixlore.dev>
References: <45395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45395#issuecomment-455982164
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah after trying to use Conan inside NixOS I am realising it is kinda hard since dependencies fetched through Conan often don't work because either a) if they are binaries, they have link time dependencies or b) when they are built from source they need patches to build inside Nixos (e.g. Qt).
