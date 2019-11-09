From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Fix cross-compilation
Date: Sat, 09 Nov 2019 11:49:40 +0000
Message-ID: <73088.c552092657@nixpkgs.nixlore.dev>
In-Reply-To: <73088@nixpkgs.nixlore.dev>
References: <73088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73088#issuecomment-552092657
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry about breaking cross-compilation, how do you recommend I avoid that in the future?

I'll be more careful about patches that don't seem to matter, but how should one actually test cross-compilation? For which host-target combinations? (Any combination is better than none?)
