From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 12:19:51 +0000
Message-ID: <26951.c311949654@nixpkgs.nixlore.dev>
In-Reply-To: <26951@nixpkgs.nixlore.dev>
References: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951#issuecomment-311949654
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting store prefixes with whitespace in them would be a massive undertaking for approximately zero gain. The problem is not so much Nix as the untold thousands of places in Nixpkgs and in build scripts invoked from Nixpkgs that are not whitespace-safe.

Do you have a concrete use case that needs this?
