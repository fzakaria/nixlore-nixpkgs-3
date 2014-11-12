From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: nfd
Date: Wed, 12 Nov 2014 05:45:14 +0000
Message-ID: <4954.c62673334@nixpkgs.nixlore.dev>
In-Reply-To: <4954@nixpkgs.nixlore.dev>
References: <4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4954#issuecomment-62673334
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than C++ running out of memory, I have an issue regarding where to set the config file (which it seems is set at configure time)

EDIT: I need to expose the config file such that it can be configured through `configuration.nix`
