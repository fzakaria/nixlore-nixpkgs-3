From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Thu, 26 Jan 2017 11:55:53 +0000
Message-ID: <22058.c275371651@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275371651
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin What about having `let nixpkgsAsOf = import (builtins.fetchurl "https://nixos.org/nixpkgs-as-of.nix"); in` at the top of every file?
