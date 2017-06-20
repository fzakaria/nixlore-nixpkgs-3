From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 20 Jun 2017 14:17:07 +0000
Message-ID: <26021.c309769647@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-309769647
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked down the cause of libraries being loaded incorrectly from /usr/bin/:

https://github.com/NixOS/nix/pull/1417

So I was able to re-enable checks for a few packages.

I'm still working on the hash changes.
