From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.0 -> 3.1.2
Date: Sun, 09 Jun 2019 11:36:43 +0000
Message-ID: <62147.c500205280@nixpkgs.nixlore.dev>
In-Reply-To: <62147@nixpkgs.nixlore.dev>
References: <62147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62147#issuecomment-500205280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my NixPkgs experience I'd personally prefer to have e.g. `common.nix` and each of the pair could add a couple flags to this base.  So far the expression are almost exactly the same and I suspect future fixes would often need to be applied to both.

EDIT: we're actually successfully using a sharing approach even for Firefox where the differences are much larger: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/packages.nix
