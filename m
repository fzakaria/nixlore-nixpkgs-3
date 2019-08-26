From: "davidweichiang" <davidweichiang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: skip macOS system frameworks
Date: Mon, 26 Aug 2019 21:11:44 +0000
Message-ID: <67470.c525034388@nixpkgs.nixlore.dev>
In-Reply-To: <67470@nixpkgs.nixlore.dev>
References: <67470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67470#issuecomment-525034388
X-GitHub-Login: davidweichiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I thought the reason 2.7/default.nix doesn't need this is because it applies [use-correct-tcl-tk-on-darwin.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/2.7/use-correct-tcl-tk-on-darwin.patch).
