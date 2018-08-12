From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: linux: inherit texinfo in stage4 instead of the final stdenv
Date: Sun, 12 Aug 2018 11:36:12 +0000
Message-ID: <44932.c412336785@nixpkgs.nixlore.dev>
In-Reply-To: <44932@nixpkgs.nixlore.dev>
References: <44932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44932#issuecomment-412336785
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap tools weren't in stdenv closure, but they were in texinfo's and this fixes the problem
