From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Add service module and test for Taskserver
Date: Tue, 05 Apr 2016 20:17:12 +0000
Message-ID: <14476.c205974078@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476#issuecomment-205974078
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain a bit more what is the `nixos-taskserver` binary doing, and why we need an extra tool?  Shouldn't we contribute such tool upstream instead?  Why is it implemented in 3 different languages: Nix, Bash and C?
