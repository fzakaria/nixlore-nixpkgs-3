From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark doesn't run from nix-shell
Date: Thu, 21 Sep 2017 12:06:03 +0000
Message-ID: <29638.c331136643@nixpkgs.nixlore.dev>
In-Reply-To: <29638@nixpkgs.nixlore.dev>
References: <29638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29638#issuecomment-331136643
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean running the binary from the build tree without `make install`? That's probably an upstream problem (or rather, works as designed).
