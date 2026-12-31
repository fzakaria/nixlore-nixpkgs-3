From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: 1.17.0 -> 1.19.0
Date: Thu, 31 Dec 2026 14:49:10 +0000
Message-ID: <609828.c8257199419@nixpkgs.nixlore.dev>
In-Reply-To: <609828@nixpkgs.nixlore.dev>
References: <609828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609828#issuecomment-8257199419
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you squash these three commits into one?

The addition of the update script and adoption are separate changes that don't belong into the update commit and vice versa. See our [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

https://github.com/NixOS/nixpkgs/blob/3c91ab8350057d46a4b8ed1d93e98d5c44552484/CONTRIBUTING.md?plain=1#L542
