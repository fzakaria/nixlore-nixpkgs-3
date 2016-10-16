From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sun, 16 Oct 2016 12:19:30 +0000
Message-ID: <14907.c254043774@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-254043774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, explained in 577fefe1d36. (We've always been attempting those bogus substitutions, only it was silent.)
