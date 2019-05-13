From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Mon, 13 May 2019 13:34:00 +0000
Message-ID: <61202.c491824315@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491824315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems just like adding the locale, not selecting it **by default**.  I.e. so far it seems quite possible that almost noone is using `C.UTF-8` with glibc.  EDIT: well, except systemd, but [>= 241](https://github.com/systemd/systemd/commit/03475e2232d6) so probably not too widely tested yet.
