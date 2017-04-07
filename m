From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Fri, 07 Apr 2017 08:34:07 +0000
Message-ID: <24586.c292476211@nixpkgs.nixlore.dev>
In-Reply-To: <24586@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#issuecomment-292476211
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a hint about what the `ocurl` packaging bug is?

If you just add `ppx_jane` to `bap`’s `buildInputs`, it will (fail to) build similarly with OCaml versions 4.02, 4.03 and 4.04. So it seems to be an issue with `bap` packaging.
