From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restrict nixpkgs
Date: Thu, 03 Mar 2016 10:41:58 +0000
Message-ID: <13625.c191701822@nixpkgs.nixlore.dev>
In-Reply-To: <13625@nixpkgs.nixlore.dev>
References: <13625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13625#issuecomment-191701822
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a problem to have a repo with Nix expressions for unfree packages, as long as they don't try to download packages in dubious ways (e.g. use Bittorrent rather than `requireFile`).
