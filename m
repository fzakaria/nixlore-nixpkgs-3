From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Fri, 08 Jun 2018 18:06:42 +0000
Message-ID: <41375.c395842327@nixpkgs.nixlore.dev>
In-Reply-To: <41375@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#issuecomment-395842327
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji: wait a second, we just noticed that this breaks builds for darwin (libutempter is linux-only)
