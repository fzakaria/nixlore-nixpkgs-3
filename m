From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env: Install-name/uninstall-name mismatch
Date: Sat, 19 Sep 2015 11:42:21 +0000
Message-ID: <9937.c141653879@nixpkgs.nixlore.dev>
In-Reply-To: <9937@nixpkgs.nixlore.dev>
References: <9937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9937#issuecomment-141653879
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn’t the solution adding `-eA`?

And in the long term finally changing `-i` to mean `-iA`?
