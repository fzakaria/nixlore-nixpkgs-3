From: "Wraul" <Wraul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Tue, 31 Mar 2020 18:27:58 +0000
Message-ID: <79370.r384986255@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#pullrequestreview-384986255
X-GitHub-Login: Wraul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to utilize this PR for my Raspberry pi 3. The way I'm doing things currently is by cross-compiling on a Ubuntu machine and deploying the result to the rpi using nixops.

The cross-compilation didn't work without a couple of changes, though. So I thought I should make you aware of this fact.

I have left two code comments which should show the changes I made.
Though I'm very new to Nix so this is most likely not the way to go about fixing this, but it did at least allow me to get through the compilation.
