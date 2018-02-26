From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Only build libseccomp on supported systems
Date: Mon, 26 Feb 2018 17:08:23 +0000
Message-ID: <35522.c368574516@nixpkgs.nixlore.dev>
In-Reply-To: <35522@nixpkgs.nixlore.dev>
References: <35522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35522#issuecomment-368574516
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see there is some `nameValuePair ("is" + name)` magic. *Please* don't do that. It makes it impossible to grep for the definition of identifiers.
