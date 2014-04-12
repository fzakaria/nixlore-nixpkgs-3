From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tcl/tk: update to 8.5.15, fix #1479
Date: Sat, 12 Apr 2014 08:47:07 +0000
Message-ID: <1515.c40275391@nixpkgs.nixlore.dev>
In-Reply-To: <1515@nixpkgs.nixlore.dev>
References: <1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1515#issuecomment-40275391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing symbols seem to be from fontconfig. I added it for darwin. (Also merged master into the test-1515 branch.)
