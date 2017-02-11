From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add icu support
Date: Sat, 11 Feb 2017 10:39:13 +0000
Message-ID: <22649.c279135789@nixpkgs.nixlore.dev>
In-Reply-To: <22649@nixpkgs.nixlore.dev>
References: <22649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22649#issuecomment-279135789
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, as I understand it, some libraries will use icu while others use libiconv and to avoid ambiguity, you would want to ensure a uniform unicode conversion library all across.

But @FRidh is absolutely correct that it should be disabled by default (and now is).
