From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: 19-20140130 -> 19-20161030
Date: Fri, 25 Nov 2016 06:58:18 +0000
Message-ID: <20592.c262892263@nixpkgs.nixlore.dev>
In-Reply-To: <20592@nixpkgs.nixlore.dev>
References: <20592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20592#issuecomment-262892263
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh dear, I did neglect to update the source hash. However, in my branch `nix-build ./default.nix -A portaudio` fetches and builds `portaudio-19-20161030` without complaining about a hash mismatch.

Can anyone else confirm this?
