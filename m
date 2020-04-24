From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: 8.2 -> 8.3
Date: Fri, 24 Apr 2020 00:34:06 +0000
Message-ID: <85825.c618738936@nixpkgs.nixlore.dev>
In-Reply-To: <85825@nixpkgs.nixlore.dev>
References: <85825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85825#issuecomment-618738936
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @alyssais. ACL2 isn't supposed to be fundamentally platform-specific or anything, so I guess "broken" is more appropriate than "unsupported" here (?). I've now marked it as broken on aarch64-linux specifically. I also changed the platforms list to "all", since it's supposed to run on Darwin as well, according to upstream. But it seems that ofborg doesn't test PRs on Darwin, and I don't have a Darwin machine to test on, either...
