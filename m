From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use consistent package naming for HEAD.nix files
Date: Tue, 09 May 2017 10:50:35 +0000
Message-ID: <25631.c300128665@nixpkgs.nixlore.dev>
In-Reply-To: <25631@nixpkgs.nixlore.dev>
References: <25631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25631#issuecomment-300128665
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Haskell compiler has a very precise version number and I want the Nix expression to use that particular version, too.

So does the Coq compiler, and I had requested for the precise version taken from the git tags, but the disambiguation convention is to use commit date, which is better for scaling and automation.
