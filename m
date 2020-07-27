From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Mon, 27 Jul 2020 18:59:07 +0000
Message-ID: <75584.r456048632@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#pullrequestreview-456048632
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I think the docs you've provided and example module are helpful. I'd be happy to be an early adopter of this package since my CoreRAD module already uses the settings attribute with a bespoke Nix -> JSON -> TOML conversion: https://github.com/NixOS/nixpkgs/pull/89781.

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
