From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sun, 15 Jul 2018 20:57:44 +0000
Message-ID: <43560.c405117788@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#issuecomment-405117788
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless supporting `packageOverrides` imposes severe hardship on us, we should *not* remove it. We shouldn't get in the habit of unnecessarily breaking people's configurations.

Also, we really shouldn't spam people's consoles with huge walls of text via `lib.warn`. *If* it's really necessary to warn people, it should be a short reference to the manual.
