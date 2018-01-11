From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 20:27:59 +0000
Message-ID: <33353.c357051380@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-357051380
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti That's true. The idea here would be steering people towards the package set that *is* cached, even if that caching happens regardless. I think I lean against it though; changing things to compensate for unportability just creates more unportability.

@dhess https://hydra.nixos.org/jobset/nixpkgs/ericson2314-cross-trunk well now I made it worse, but I think I can after make it better.
