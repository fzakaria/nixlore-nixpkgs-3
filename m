From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Fix cross-compilation
Date: Fri, 06 Dec 2019 21:42:56 +0000
Message-ID: <73088.c562747674@nixpkgs.nixlore.dev>
In-Reply-To: <73088@nixpkgs.nixlore.dev>
References: <73088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73088#issuecomment-562747674
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this fixes groff cross-compilation, which is required for man, which is pretty useful to have on NixOS :-)
