From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] Staging next
Date: Mon, 08 Jul 2019 09:29:11 +0000
Message-ID: <64236.c509151798@nixpkgs.nixlore.dev>
In-Reply-To: <64236@nixpkgs.nixlore.dev>
References: <64236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64236#issuecomment-509151798
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin stdenv won't build, at least on Hydra: https://hydra.nixos.org/build/95653283  I don't know if that's also some impurity from the builders.
