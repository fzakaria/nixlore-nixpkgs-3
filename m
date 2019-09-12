From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-db: set less as default pager
Date: Thu, 12 Sep 2019 14:27:04 +0000
Message-ID: <68401.c530851372@nixpkgs.nixlore.dev>
In-Reply-To: <68401@nixpkgs.nixlore.dev>
References: <68401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68401#issuecomment-530851372
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be problematic when less isn't available? It certainly is included in a basic installation of NixOS, but I'm not sure about funkier stuff like alpine for instance.

It should still fall back to cat if less isn't available (and PAGER isn't set).
