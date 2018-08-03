From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 18.1.5->18.1.2 [revert]
Date: Fri, 03 Aug 2018 05:47:27 +0000
Message-ID: <44383.c410151202@nixpkgs.nixlore.dev>
In-Reply-To: <44383@nixpkgs.nixlore.dev>
References: <44383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44383#issuecomment-410151202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the AMD situation is getting complex here.  `amdgpu` users actually have problems with 18.1.2 and so far only reverting to 18.0.x helped (and there's how to avoid rebuilds, too): https://github.com/NixOS/nixpkgs/issues/44183
