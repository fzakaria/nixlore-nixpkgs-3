From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtconnectivity: fix darwin build
Date: Sat, 16 Feb 2019 19:59:05 +0000
Message-ID: <55910.c464378832@nixpkgs.nixlore.dev>
In-Reply-To: <55910@nixpkgs.nixlore.dev>
References: <55910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55910#issuecomment-464378832
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl It looks like you also need to include `cf-private` as an input to each Qt package set from `all-packages.nix`.
