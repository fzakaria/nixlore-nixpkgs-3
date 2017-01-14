From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sat, 14 Jan 2017 19:34:08 +0000
Message-ID: <21734.c272647382@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-272647382
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s a lot of code for `buildPythonApplication`.

I’d also rename it to something more specific (my proposal is `nix-prefetch-and-update`).
