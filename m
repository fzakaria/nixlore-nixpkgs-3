From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskwarrior: Fix bash completion
Date: Sun, 21 Jan 2018 12:22:50 +0000
Message-ID: <33717.c359244388@nixpkgs.nixlore.dev>
In-Reply-To: <33717@nixpkgs.nixlore.dev>
References: <33717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33717#issuecomment-359244388
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because `nix-shell` does not import completions at all afaik.

For what I know, `taskwarrior` has to be installed to check whether completions are available.
