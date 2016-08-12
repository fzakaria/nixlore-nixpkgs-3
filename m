From: "geck333" <geck333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem when trying to package nuitka
Date: Fri, 12 Aug 2016 16:48:39 +0000
Message-ID: <17529.c239498492@nixpkgs.nixlore.dev>
In-Reply-To: <17529@nixpkgs.nixlore.dev>
References: <17529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17529#issuecomment-239498492
X-GitHub-Login: geck333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, problem with **uuid** do not require patching - i solved this by adding "**libuuid**" to the buildInputs in my shell.nix file.
