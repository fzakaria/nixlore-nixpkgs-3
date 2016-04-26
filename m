From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] windows improvements, mainly cross: linux -> mingw
Date: Tue, 26 Apr 2016 09:19:52 +0000
Message-ID: <14920.c214680546@nixpkgs.nixlore.dev>
In-Reply-To: <14920@nixpkgs.nixlore.dev>
References: <14920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14920#issuecomment-214680546
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see little advantage in applying a mingw-specific patch on other platforms. In particular, the added dependency on autotools would probably lengthen stdenv bootstrapping.
