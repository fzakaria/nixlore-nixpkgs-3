From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Use a patched QEMU for testing
Date: Thu, 17 Nov 2016 16:58:59 +0000
Message-ID: <20500.c261303756@nixpkgs.nixlore.dev>
In-Reply-To: <20500@nixpkgs.nixlore.dev>
References: <20500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20500#issuecomment-261303756
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: These problems are not only surfacing with user namespaces but also on non-NixOS without user namespaces. I guess the reason we didn't get bug reports yet is that the amount of people running NixOS tests on non-NixOS systems is close to zero. For the issue related to `go`, I expect it to surface in a few days or weeks.
