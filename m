From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Wed, 23 Dec 2015 19:07:31 +0000
Message-ID: <11878.c166972521@nixpkgs.nixlore.dev>
In-Reply-To: <11878@nixpkgs.nixlore.dev>
References: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-166972521
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it's enough to merge this way, then watch Hydra for breakages and selectively switch the failing packages back to an older boost version.
