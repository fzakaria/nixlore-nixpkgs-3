From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC: darwin support
Date: Mon, 20 Jun 2016 17:05:57 +0000
Message-ID: <16355.c227205006@nixpkgs.nixlore.dev>
In-Reply-To: <16355@nixpkgs.nixlore.dev>
References: <16355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16355#issuecomment-227205006
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't really do anything for Linux... Is there a reason Linux has patchelf in stdenv and Darwin doesn't? Would it be possible to add a no-op when calling "patchelf" on Darwin?
