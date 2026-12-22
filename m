From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.3.1 -> 3.3.2
Date: Tue, 22 Dec 2026 00:33:14 +0000
Message-ID: <603284.c7931790835@nixpkgs.nixlore.dev>
In-Reply-To: <603284@nixpkgs.nixlore.dev>
References: <603284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603284#issuecomment-7931790835
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether this is a fluke or build machine CPU generation dependence… OneAPI with one of the tests builds just finr for me on top of `master`. 

@balsoft @kilyanni @recutita Should this depend on eudev or `udev` (which is from systemd)?
