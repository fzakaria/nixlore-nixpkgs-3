From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: Incompatible library version: libnatspec.0.dylib requires version 8.0.0 or later
Date: Sat, 16 May 2015 22:23:59 +0000
Message-ID: <7646.c102706064@nixpkgs.nixlore.dev>
In-Reply-To: <7646@nixpkgs.nixlore.dev>
References: <7646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7646#issuecomment-102706064
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening this since I'm running into it too on master.

It's quite strange, the `libiconv.dylib` referenced in the error **is** version 8.. Apple's libiconv is version 7, but I don't see any references to it :/
