From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce isBootstrap for conditionals
Date: Sat, 21 Jul 2018 20:53:12 +0000
Message-ID: <43439.c406822921@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439#issuecomment-406822921
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a good example https://github.com/NixOS/nixpkgs/commit/2badf9a6f88e5620f428b55f3bdedfe041ebf76c, libffi is part of the stdenv so this pulls in a bunch of new dependencies.
