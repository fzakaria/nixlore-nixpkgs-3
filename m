From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 17:31:17 +0000
Message-ID: <40816.c390725115@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390725115
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a timeout problem with the aarch64 build machine on long builds.

The error here come from the Cython package that the aarch64 machine is not able to compile in time : https://hydra.nixos.org/build/72894188
