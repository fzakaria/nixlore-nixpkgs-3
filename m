From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Mon, 13 May 2019 00:45:38 +0000
Message-ID: <61202.c491643486@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491643486
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @fridh @peti Does this all seem reasonable? I think it can simplify a lot of glibc special casing in Nixpkgs (https://github.com/NixOS/nixpkgs/search?q=glibclocales&unscoped_q=glibclocales).
