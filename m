From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Fri, 08 May 2015 00:04:14 +0000
Message-ID: <7732.c100051912@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-100051912
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm So your suggestion is to remove the isDarwin and simply set the CFLAGS everywhere? Confirm for me and I will update the patch.
