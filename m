From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.parseDrvName has trouble with git SHAs in the version component
Date: Sun, 16 Dec 2018 22:29:17 +0000
Message-ID: <52406.c447682257@nixpkgs.nixlore.dev>
In-Reply-To: <52406@nixpkgs.nixlore.dev>
References: <52406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52406#issuecomment-447682257
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cannot work. Nix requires that versions start with a digit (so you cannot use git hashes as versions by themselves).
