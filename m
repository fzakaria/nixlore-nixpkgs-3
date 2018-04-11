From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.0.1 -> 7.0.2
Date: Wed, 11 Apr 2018 09:06:40 +0000
Message-ID: <38690.c380382025@nixpkgs.nixlore.dev>
In-Reply-To: <38690@nixpkgs.nixlore.dev>
References: <38690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38690#issuecomment-380382025
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after overriding apsw with `setupPyBuildFlags = [ "--enable-all-extensions" ];` I'm getting `SQLError: no such module: fts4`.
