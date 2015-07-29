From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update utop and camlp4
Date: Wed, 29 Jul 2015 05:01:15 +0000
Message-ID: <9028.c125843772@nixpkgs.nixlore.dev>
In-Reply-To: <9028@nixpkgs.nixlore.dev>
References: <9028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9028#issuecomment-125843772
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About camlp4, please check that the `postConfigure` hook is still needed (I think they’ve solved part of the issue upstream https://github.com/ocaml/camlp4/commit/81ed5cf2e857c08e433d891328767ad7f07f1447). Can you also replace `fetchurl` by `fetchzip` or `fetchFromGitHub` that are more reliable than the first. Thank you.
