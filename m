From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: remove extra buildInputs
Date: Thu, 09 Apr 2020 20:37:11 +0000
Message-ID: <84384.c611740802@nixpkgs.nixlore.dev>
In-Reply-To: <84384@nixpkgs.nixlore.dev>
References: <84384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84384#issuecomment-611740802
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu that hydra build was still from a version with `breakpointHook` installed.

I was able to compile `k3s` just fine. A (still scheduled) build on hydra can be found here: https://hydra.nixos.org/build/116387472
