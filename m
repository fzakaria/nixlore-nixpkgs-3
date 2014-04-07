From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Mon, 07 Apr 2014 13:12:37 +0000
Message-ID: <2129.c39727486@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-39727486
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`requireFile` should not be used in Nixpkgs. If the license allows redistribution, then we should just mirror those files somewhere (e.g. on tarballs.nixos.org).
