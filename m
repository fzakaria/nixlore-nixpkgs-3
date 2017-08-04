From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to build on current master
Date: Fri, 04 Aug 2017 15:16:53 +0000
Message-ID: <27916.c320275622@nixpkgs.nixlore.dev>
In-Reply-To: <27916@nixpkgs.nixlore.dev>
References: <27916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27916#issuecomment-320275622
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by using autoconf, the way we were packaging it was deprecated upstream anyway. Updated it while at it.
