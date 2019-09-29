From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: Switch to a system user
Date: Sun, 29 Sep 2019 21:32:40 +0000
Message-ID: <69371.c536343238@nixpkgs.nixlore.dev>
In-Reply-To: <69371@nixpkgs.nixlore.dev>
References: <69371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69371#issuecomment-536343238
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I did, and it would work in my setup, but it would break for people using the unix socket because they cannot add users into the memcached group and hence not write the socket
