From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu_test: disable features that are not needed for tests (closure 641 -> 335.3M)
Date: Tue, 20 Oct 2020 21:58:07 +0000
Message-ID: <49403.c713163831@nixpkgs.nixlore.dev>
In-Reply-To: <49403@nixpkgs.nixlore.dev>
References: <49403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49403#issuecomment-713163831
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I also did successfully run `nixosTests.cage` (which does screenshots and OCR), `nixosTests.bittorrent` (which does some more fancy networking stuff with multiple switches), and `nixosTests.signal-desktop` (GUI, but X).

IMHO, this should be good enough (tm) to merge. Do you want to squash 54e6cfc1efd8e563371fee815389e51554998eef and 0a55c5dada75480342ee9b58932d612438793302 together?
