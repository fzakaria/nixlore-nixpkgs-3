From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix sha256 for 3.2.3
Date: Sun, 28 Oct 2018 06:54:56 +0000
Message-ID: <49322.c433681253@nixpkgs.nixlore.dev>
In-Reply-To: <49322@nixpkgs.nixlore.dev>
References: <49322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49322#issuecomment-433681253
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The discrepancy appears to be due to upstream replacing the tarball with a new one that adds bundled dependencies (compared to the tarball from the nixos.org cache).
