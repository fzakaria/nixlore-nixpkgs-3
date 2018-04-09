From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple applications with .desktop file not missing/provided
Date: Mon, 09 Apr 2018 18:22:05 +0000
Message-ID: <36953.c379846789@nixpkgs.nixlore.dev>
In-Reply-To: <36953@nixpkgs.nixlore.dev>
References: <36953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36953#issuecomment-379846789
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ACK, though too low on _my_ priority list to realistically do something about it myself.  Over long term I'd imagine a package linter that scans the built output for various issues (also e.g. `ldd -r` checks).  EDIT: lintian could be a source of inspiration.
