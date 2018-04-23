From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: reduce closure size
Date: Mon, 23 Apr 2018 16:21:40 +0000
Message-ID: <39254.c383635638@nixpkgs.nixlore.dev>
In-Reply-To: <39254@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254#issuecomment-383635638
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 exactly... and it's quite hard to write such kind of tests since this is not supported by the NixOS test framework. The EC2 tests is doing this, and it's not trivial:/
