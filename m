From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added libcxxabi workaround
Date: Sun, 04 Oct 2015 18:53:32 +0000
Message-ID: <10093.c145374622@nixpkgs.nixlore.dev>
In-Reply-To: <10093@nixpkgs.nixlore.dev>
References: <10093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10093#issuecomment-145374622
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga removing the libstdc++.so export (on master's version) from the chrootenv allows to play both dota 2 and civ 5, can that export be made optional ?
