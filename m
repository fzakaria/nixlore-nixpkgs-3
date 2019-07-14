From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalyr: init at git-20190628
Date: Sun, 14 Jul 2019 08:57:59 +0000
Message-ID: <64721.r261572484@nixpkgs.nixlore.dev>
In-Reply-To: <64721@nixpkgs.nixlore.dev>
References: <64721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64721#pullrequestreview-261572484
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not belong in `python-packages.nix`. It's an application that happened to be written in Python. The expression should be moved, and it should be called from `all-packages.nix`.
