From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime: 3.0.1 -> 3.0.5
Date: Sun, 10 Dec 2017 08:47:31 +0000
Message-ID: <32520.c350533767@nixpkgs.nixlore.dev>
In-Reply-To: <32520@nixpkgs.nixlore.dev>
References: <32520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32520#issuecomment-350533767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke `notmuch` tests on Hydra: https://hydra.nixos.org/build/65738673
EDIT: you're motivated by notmuch, and that makes it all even more suspicious.
