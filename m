From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: mention that dhcpcd stopped giving IPv4 addresses to bridges
Date: Sat, 04 Apr 2020 00:06:18 +0000
Message-ID: <82295.c608867094@nixpkgs.nixlore.dev>
In-Reply-To: <82295@nixpkgs.nixlore.dev>
References: <82295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82295#issuecomment-608867094
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proposed an assertion in https://github.com/NixOS/nixpkgs/pull/84221. As this issue is already a blocker, I think https://github.com/NixOS/nixpkgs/pull/84221 should be also either marked as a blocker or else rejected, as the error message will be primarily useful to people doing the migration to 20.03.
