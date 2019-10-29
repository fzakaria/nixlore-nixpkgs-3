From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Tue, 29 Oct 2019 08:52:53 +0000
Message-ID: <71318.c547318216@nixpkgs.nixlore.dev>
In-Reply-To: <71318@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#issuecomment-547318216
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a second look, I think the vpnc script need also to be patched to use /nix/store paths for its dependencies (`ip`, `netstat`, `awk`, ...), as in the original vpnc derivation.
