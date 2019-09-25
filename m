From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No local socket support in Erlang
Date: Wed, 25 Sep 2019 22:16:52 +0000
Message-ID: <69298.c535245269@nixpkgs.nixlore.dev>
In-Reply-To: <69298@nixpkgs.nixlore.dev>
References: <69298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69298#issuecomment-535245269
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found the problem. Current supported version is 22.0.4 while `local` as a flag in `sockets:supports/1` is available in 22.1+
