From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gandi-cli: 0.19 -> 1.3
Date: Fri, 30 Nov 2018 20:08:34 +0000
Message-ID: <51284.r180430033@nixpkgs.nixlore.dev>
In-Reply-To: <51284@nixpkgs.nixlore.dev>
References: <51284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51284#pullrequestreview-180430033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should be using `buildPythonApplication` instead of `buildPythonPackage`.

See the python section of the nixpkgs for details on how to use it.
