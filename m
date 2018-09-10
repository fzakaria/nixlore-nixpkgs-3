From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentracker: 2016-10-02 -> 2018-05-26
Date: Mon, 10 Sep 2018 21:21:01 +0000
Message-ID: <46437.c420065324@nixpkgs.nixlore.dev>
In-Reply-To: <46437@nixpkgs.nixlore.dev>
References: <46437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46437#issuecomment-420065324
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git://` is very different from `ssh://`. It is a plain text protocol designed for git. In nixpkgs we prefer https over the git protocol, because many users rely on trust-on-first-use to get the initial checksum and https also works fine behind cooperate proxies.
