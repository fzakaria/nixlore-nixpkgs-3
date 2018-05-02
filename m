From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: http to https
Date: Wed, 02 May 2018 12:59:23 +0000
Message-ID: <39793.c385969060@nixpkgs.nixlore.dev>
In-Reply-To: <39793@nixpkgs.nixlore.dev>
References: <39793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39793#issuecomment-385969060
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap should probably use `<nix/fetchurl.nix>`, in which case https is not a problem.
