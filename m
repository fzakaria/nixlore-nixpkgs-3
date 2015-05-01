From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: Incompatible library version: libnatspec.0.dylib requires version 8.0.0 or later
Date: Fri, 01 May 2015 01:37:30 +0000
Message-ID: <7646.c98019852@nixpkgs.nixlore.dev>
In-Reply-To: <7646@nixpkgs.nixlore.dev>
References: <7646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7646#issuecomment-98019852
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of the libiconv dylib version mismatch, right?
