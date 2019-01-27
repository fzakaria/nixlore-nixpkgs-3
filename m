From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Firefox overlay fails on 18.09
Date: Sun, 27 Jan 2019 18:32:41 +0000
Message-ID: <54714.c457942189@nixpkgs.nixlore.dev>
In-Reply-To: <54714@nixpkgs.nixlore.dev>
References: <54714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54714#issuecomment-457942189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's a problem in the overlay, apparently :-)  We have a pre-caution check that the firefox output doesn't retain references to compiler, and that gets broken (looking at the error).
