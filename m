From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] firefox: Add patch to fix AES GCM IV bit size
Date: Wed, 13 May 2020 23:35:15 +0000
Message-ID: <87773.c628300051@nixpkgs.nixlore.dev>
In-Reply-To: <87773@nixpkgs.nixlore.dev>
References: <87773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87773#issuecomment-628300051
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is only relevant when using NSS 3.52; 20.03 uses [3.49.2](https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/development/libraries/nss/default.nix) and 19.09 uses [3.46.1](https://github.com/NixOS/nixpkgs/blob/release-19.09/pkgs/development/libraries/nss/default.nix), so I don't think it should need backporting unless the plan is to bump the NSS versions on those releases too?
