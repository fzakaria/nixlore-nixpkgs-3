From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extend compiler wrapper scripts to allow compilation of "/dev/null" input.
Date: Mon, 02 Jul 2012 15:22:39 +0000
Message-ID: <31.c6711048@nixpkgs.nixlore.dev>
In-Reply-To: <31@nixpkgs.nixlore.dev>
References: <31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31#issuecomment-6711048
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will cause a stdenv rebuild, so we can put this into stdenv-updates.

@edolstra Any objections?
