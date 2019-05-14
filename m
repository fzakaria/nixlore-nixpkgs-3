From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr: fix cross-compilation
Date: Tue, 14 May 2019 09:48:18 +0000
Message-ID: <61245.c492168289@nixpkgs.nixlore.dev>
In-Reply-To: <61245@nixpkgs.nixlore.dev>
References: <61245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61245#issuecomment-492168289
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if Linux has a way to disable binfmt in a process? That would help avoid cases like this.

I dug around for a bit, and it doesn't look like it. This might be worth filing a kernel feature request for.
