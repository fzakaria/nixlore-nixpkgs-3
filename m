From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Ocsigen
Date: Tue, 12 Aug 2014 20:03:26 +0000
Message-ID: <2930.c51969063@nixpkgs.nixlore.dev>
In-Reply-To: <2930@nixpkgs.nixlore.dev>
References: <2930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2930#issuecomment-51969063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- It would be nicer if the new `meta.license` records were from `stdenv.lib.licenses` (and more precise, as in the case of "LGPL").
- ocsigen-deriving is missing version (presumably 0.6.2 by the tag).

Otherwise it seems fine to me.
