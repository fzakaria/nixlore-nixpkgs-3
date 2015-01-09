From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Fri, 09 Jan 2015 19:38:56 +0000
Message-ID: <5676.c69386937@nixpkgs.nixlore.dev>
In-Reply-To: <5676@nixpkgs.nixlore.dev>
References: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676#issuecomment-69386937
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably instead consider what those checks should actually mean/whether they are necessary. E.g.: Why does glibc require gcc? Is it instead that glibc requires not darwin?
