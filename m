From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libbitcoin 1.0.10
Date: Sun, 06 Oct 2013 09:18:16 +0000
Message-ID: <964.c25764923@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964#issuecomment-25764923
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like pkg-config has a setup hook that exports PKG_CONFIG_PATH in builds and it's of course not exported(if you don't do it yourself) in buildEnv and this is really not a problem.
Just merge this, i might use version from github which has some usefull additional functions, but we can update later.
