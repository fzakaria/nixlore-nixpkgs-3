From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] lorri: init at unstable-2019-10-30 (backport)
Date: Fri, 15 Nov 2019 11:26:06 +0000
Message-ID: <73451.c554324241@nixpkgs.nixlore.dev>
In-Reply-To: <73451@nixpkgs.nixlore.dev>
References: <73451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73451#issuecomment-554324241
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, porting that to the perl code should be straightforward - can you port testScript to perl?

Let’s just remove the test in the backport, so that we don’t have to backport them any time we improve them on master.
