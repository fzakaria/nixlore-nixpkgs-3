From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: do not override INSTALL_INC
Date: Mon, 27 Nov 2017 16:15:22 +0000
Message-ID: <30808.c347233211@nixpkgs.nixlore.dev>
In-Reply-To: <30808@nixpkgs.nixlore.dev>
References: <30808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30808#issuecomment-347233211
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to symlink `lua.hpp` and this broke `solarus` (at least). Fixed in b00c65103d84ee5218290b14b0b0757f92c23891.
