From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help2man seems to be broken
Date: Thu, 02 Jul 2015 14:26:15 +0000
Message-ID: <5988.c118049735@nixpkgs.nixlore.dev>
In-Reply-To: <5988@nixpkgs.nixlore.dev>
References: <5988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5988#issuecomment-118049735
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no bug in help2man (see e.g. https://lists.debian.org/debian-mentors/2012/04/msg00031.html). Document generation of libbladeRF was fixed in https://github.com/Nuand/bladeRF/commit/39cd5de28030ad8af2777a9b6fa88da23c2f442b. I have updated libbladeRF in a5360c5b6edd150673b29b90f95e0eee840d6766.
