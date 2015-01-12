From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Mon, 12 Jan 2015 11:40:24 +0000
Message-ID: <5725.c69558420@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-69558420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should change `packageOverrides` semantics to handle such things automatically, but it would make its behavior more complex (and thus more difficult to understand). I don't know.
