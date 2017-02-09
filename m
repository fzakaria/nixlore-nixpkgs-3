From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghcjs/base.nix: Take ghcjsNodePkgs as argument
Date: Thu, 09 Feb 2017 14:17:16 +0000
Message-ID: <22574.c278653153@nixpkgs.nixlore.dev>
In-Reply-To: <22574@nixpkgs.nixlore.dev>
References: <22574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22574#issuecomment-278653153
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, no.

nix paths are always resolved relative to the source file. I can’t see how the first part could happen?
