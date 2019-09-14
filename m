From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Sat, 14 Sep 2019 14:31:04 +0000
Message-ID: <68193.r288322977@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#pullrequestreview-288322977
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you!

While I do not like the verbosity of C++ compared to Nix, this code has better handling of corner cases and error messages than the previous script. However, I would suggest to implement as much as possible in Nix, instead of C++, when possible.

Reviewed-by: nbp <nbp@users.noreply.github.com>
