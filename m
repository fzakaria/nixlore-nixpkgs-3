From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The setup-hook of Qt5 add unwanted dependencies to packages.
Date: Wed, 24 Jun 2015 14:21:58 +0000
Message-ID: <8483.c114884809@nixpkgs.nixlore.dev>
In-Reply-To: <8483@nixpkgs.nixlore.dev>
References: <8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8483#issuecomment-114884809
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `tiled`,  I believe `qttools` is only used at build time, if it was not propagated, these is no
install time dependency on it.
