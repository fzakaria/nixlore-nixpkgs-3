From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 12:04:42 +0000
Message-ID: <42832.c404813706@nixpkgs.nixlore.dev>
In-Reply-To: <42832@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#issuecomment-404813706
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I’m not sure why this was merged, when it’s just a dump of multiple files directly into the nix expression. Sorry to say, but these changes makes the whole thing *completely unmaintainable*. :anger:

I’d rather revert and have it reworked tbh.
