From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] djvulibre: adopt
Date: Sun, 22 Sep 2019 05:39:01 +0000
Message-ID: <69046.c533851737@nixpkgs.nixlore.dev>
In-Reply-To: <69046@nixpkgs.nixlore.dev>
References: <69046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69046#issuecomment-533851737
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally this should indeed be split into a lib and a set of tools. Considering the rebuilding, we should target staging instead of master so if you have the time to do that split, we might as well do that first.
