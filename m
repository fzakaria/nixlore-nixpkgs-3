From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: Make it possible to adjust RAM allocation at runtime
Date: Fri, 24 Feb 2017 10:42:40 +0000
Message-ID: <23129.c282261256@nixpkgs.nixlore.dev>
In-Reply-To: <23129@nixpkgs.nixlore.dev>
References: <23129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23129#issuecomment-282261256
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't setting `QEMU_OPTS="-m SIZE"` work?
