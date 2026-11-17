From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Tue, 17 Nov 2026 08:11:14 +0000
Message-ID: <585287.c6942471783@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6942471783
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117081114.0As6NgXI64Puc0DjNIVSvOuinW86F4o1je1RNUzCWog@z>

`openai-agents`, one of the broken dependencies, just merged WebSocket 17 support in https://github.com/openai/openai-agents-python/pull/6044, I'll try to backport that so we'd have one less broken package here.

That said, the breakage is unrelated to this change as far as I can tell.
