From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 20:05:59 +0000
Message-ID: <45432.c415161978@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-415161978
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the last texlive-2017 update in #40826 , the non-binary TeX packages were built as fixed-output derivations. This property was dropped in #40826 for reasons explained there (mainly maintainability, transparency). @vcunat has voiced [concerns about that and suggested](https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415139963)  that we go back to fixed-output.

It's not a question directly related to the 2017->2018 update. But if we want to go back to fixed-output we should make it part of this update. 

So I would like to hear people's opinions please.
