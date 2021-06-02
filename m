From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix build on armv7l
Date: Wed, 02 Jun 2021 02:12:19 +0000
Message-ID: <86532.c852657803@nixpkgs.nixlore.dev>
In-Reply-To: <86532@nixpkgs.nixlore.dev>
References: <86532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86532#issuecomment-852657803
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build for `78` is still broken and also seems to need this patch applied.

There's a PR for that too: https://github.com/NixOS/nixpkgs/pull/114942. The patch there is slightly different. We should choose one approach and apply it to both versions.
