From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 build is broken
Date: Fri, 05 Jun 2015 06:46:37 +0000
Message-ID: <7957.c109178834@nixpkgs.nixlore.dev>
In-Reply-To: <7957@nixpkgs.nixlore.dev>
References: <7957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7957#issuecomment-109178834
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtanguy `which` was required because it was used by i3-sensible-terminal & co - I fixed that some time ago here https://github.com/NixOS/nixpkgs/pull/6363. This bug looks to be unrelated entirely.

Locally, I've been working around this by just disabling the tests
