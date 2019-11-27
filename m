From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim Segmentation Fault
Date: Wed, 27 Nov 2019 15:08:05 +0000
Message-ID: <74286.c559126055@nixpkgs.nixlore.dev>
In-Reply-To: <74286@nixpkgs.nixlore.dev>
References: <74286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74286#issuecomment-559126055
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` narrowed it down to https://github.com/NixOS/nixpkgs/commit/53502fce1b9123b676f2722b2960bab30340b5ab which was part of https://github.com/NixOS/nixpkgs/pull/68882.
