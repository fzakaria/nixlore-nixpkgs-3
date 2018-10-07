From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix imperative containers
Date: Sun, 07 Oct 2018 19:42:39 +0000
Message-ID: <47917.c427680911@nixpkgs.nixlore.dev>
In-Reply-To: <47917@nixpkgs.nixlore.dev>
References: <47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47917#issuecomment-427680911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp, @samueldr verified this works. It's a bit tricky, as `nixos-container` wanted to use nixpkgs from my current channel, not from the currently generation I switched to, but I simply abused a nixos test vm to verify manually the steps outlined in https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-388855404 now work.

LGTM, should be merged and backported to 18.09 as well.
