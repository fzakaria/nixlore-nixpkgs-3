From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix stdenv-darwin; remove Bison dependency
Date: Tue, 23 Apr 2019 19:47:45 +0000
Message-ID: <59553.c485947943@nixpkgs.nixlore.dev>
In-Reply-To: <59553@nixpkgs.nixlore.dev>
References: <59553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59553#issuecomment-485947943
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is actually that `optional` is used with a list argument. `optional` should only be used with a single item.
