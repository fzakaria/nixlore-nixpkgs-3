From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib with enableQt = false will attempt to use Qt and if Qt is imported by another package
Date: Wed, 12 May 2021 14:09:14 +0000
Message-ID: <85046.c839803673@nixpkgs.nixlore.dev>
In-Reply-To: <85046@nixpkgs.nixlore.dev>
References: <85046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85046#issuecomment-839803673
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, I just bumped into it.

EDIT: I realized this only happens in `ipython`, it does not happen in `jupyter-console` (I guess because no graphical interface is assumed in the latter case).
