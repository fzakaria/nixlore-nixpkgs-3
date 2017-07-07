From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nixos-rebuild without NIX_REMOTE=daemon
Date: Fri, 07 Jul 2017 09:16:36 +0000
Message-ID: <11384.c313631241@nixpkgs.nixlore.dev>
In-Reply-To: <11384@nixpkgs.nixlore.dev>
References: <11384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11384#issuecomment-313631241
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to `NIX_REMOTE= nixos-rebuild switch` but the downloads are still going trough the daemon. It seems there is still something not working as expected.
