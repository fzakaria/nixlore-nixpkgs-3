From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 18:51:08 +0000
Message-ID: <21643.c270452945@nixpkgs.nixlore.dev>
In-Reply-To: <21643@nixpkgs.nixlore.dev>
References: <21643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643#issuecomment-270452945
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding pythonFull, do you mean that the x11support value is to be eventually removed ?

The parameter will stay; just the attibute `pkgs.pythonFull` is deprecated. The parameter is used to actually be able to build `pythonPackages.tkinter`.
