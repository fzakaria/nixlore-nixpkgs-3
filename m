From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Sat, 14 Mar 2015 01:14:59 +0000
Message-ID: <2563.c79634511@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-79634511
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it's not orthogonal, because `eval-modules.nix` hard-codes the default module list. So you can override the packages used but not the list of modules.
