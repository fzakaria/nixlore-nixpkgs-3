From: "wpcarro" <wpcarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Tue, 19 Mar 2019 15:49:27 +0000
Message-ID: <8398.c474436340@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-474436340
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joepie91 fix seemed to work for me. I'm just using `nix-env` and I'm confused about how this issue arose. I'm new to Nix, but my limited understanding gave me confidence that installations should bundle every dependency they needed to run properly. Needing to set `LOCALE_ARCHIVE` in my `~/.profile` (of all places) feels like a leaky workaround, which makes me uncomfortable.

Can someone help me better understand what exactly is going on? I've read in other threads that this is an issue with `glibc` version `2.27`. That's about all I understand at the moment. Any pointers would be greatly appreciated.
