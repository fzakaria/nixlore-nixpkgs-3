From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Tue, 03 Jun 2014 12:58:56 +0000
Message-ID: <2798.c44960766@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-44960766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the main problem was that stuff used to get dumped on stdenv and little effort was put into stabilizing it. After the errors accumulated, it was very difficult to do something about it.

Instead of this dump, we could e.g. have a stdenv flag for PRs on things that aren't being integrated yet.
