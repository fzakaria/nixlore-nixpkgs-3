From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiconv: update to 1.14
Date: Sat, 25 Oct 2014 10:52:55 +0000
Message-ID: <4419.c60478875@nixpkgs.nixlore.dev>
In-Reply-To: <4419@nixpkgs.nixlore.dev>
References: <4419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4419#issuecomment-60478875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails building on Linux. I thought it was no problem, but some packages we have explicitly link against this libintl even on Linux. I don't really know why. Any ideas?

Example: aegisub; others seen in http://hydra.nixos.org/eval/1156552?compare=1156478&full=1#tabs-now-fail.
