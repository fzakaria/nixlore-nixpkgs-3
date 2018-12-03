From: "winks" <winks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLASSPATH warning in leiningen
Date: Mon, 03 Dec 2018 22:49:00 +0000
Message-ID: <51448.c443900548@nixpkgs.nixlore.dev>
In-Reply-To: <51448@nixpkgs.nixlore.dev>
References: <51448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51448#issuecomment-443900548
X-GitHub-Login: winks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess what you're saying that it would be expected behaviour for regular nix-shell users, while being unexpected for leiningen users.

So maybe it would be best to patch out the warning in nix then?
