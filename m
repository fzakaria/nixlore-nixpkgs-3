From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opengl: enable S3TC by default
Date: Sun, 15 Mar 2020 07:20:10 +0000
Message-ID: <82630.c599176958@nixpkgs.nixlore.dev>
In-Reply-To: <82630@nixpkgs.nixlore.dev>
References: <82630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82630#issuecomment-599176958
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

S3TC should now be built directly with mesa.  This old split is obsolete, I believe, as well as S2TC.

Maybe we do need to tweak our mesa derivation, though.  I don't even know off the top of my head how to test the support.
