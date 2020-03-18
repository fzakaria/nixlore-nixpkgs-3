From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] openssl: 1.1.1d -> 1.1.1e
Date: Wed, 18 Mar 2020 21:10:48 +0000
Message-ID: <82791.c600860264@nixpkgs.nixlore.dev>
In-Reply-To: <82791@nixpkgs.nixlore.dev>
References: <82791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82791#issuecomment-600860264
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently broke `python3Packages.pyopenssl` and thus is blocking both channels.  Example failure: https://hydra.nixos.org/build/115097885 (I can reproduce it locally)
