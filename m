From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Sun, 01 Mar 2020 22:07:01 +0000
Message-ID: <81278.c593151690@nixpkgs.nixlore.dev>
In-Reply-To: <81278@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#issuecomment-593151690
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tensorflow is fixed pending merge of two PRs: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-593129212.

tensorflow 2 is sadly not fully backward-compatible with tensorflow 1, and there are a number of libraries / applications that are not moving. I’d love to see both versions in nixpkgs.
