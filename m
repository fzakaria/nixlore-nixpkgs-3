From: "luigy" <luigy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: fix musl build
Date: Fri, 04 Jan 2019 00:47:34 +0000
Message-ID: <53364.c451324653@nixpkgs.nixlore.dev>
In-Reply-To: <53364@nixpkgs.nixlore.dev>
References: <53364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53364#issuecomment-451324653
X-GitHub-Login: luigy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with the flags `configure` couldn't find `libatomic_ops` so that may be in need of some tweaking
