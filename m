From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Sun, 05 Nov 2017 10:15:02 +0000
Message-ID: <30307.c341962214@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#issuecomment-341962214
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The translate-toolkit is now a normal python library. I added a reference in ``all-packages.nix`` as suggested as it also contains some useful executables. Also rebased & squashed on current master.
