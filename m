From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use case for wine64 vs winewow?
Date: Sun, 15 Jan 2017 22:27:44 +0000
Message-ID: <21913.c272742019@nixpkgs.nixlore.dev>
In-Reply-To: <21913@nixpkgs.nixlore.dev>
References: <21913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21913#issuecomment-272742019
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should both be packaged in nixpkgs?

They are (from wine/default.nix):

build = "wineWow"; # "wine32", "wine64", "wineWow"
