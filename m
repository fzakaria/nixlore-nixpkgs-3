From: "ntruessel" <ntruessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 58.0.3029.110 -> 59.0.3071.86
Date: Sun, 11 Jun 2017 11:03:33 +0000
Message-ID: <26512.c307622248@nixpkgs.nixlore.dev>
In-Reply-To: <26512@nixpkgs.nixlore.dev>
References: <26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26512#issuecomment-307622248
X-GitHub-Login: ntruessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of `no space left on device` error messages on the build agent, I don't think the errors are very meaningful. In fact I'm typing this in the version of chromium 59 that I built yesterday using `nix-env -i chromium -f ~/nixos/nixpkgs`.
