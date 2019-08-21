From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Wed, 21 Aug 2019 09:53:14 +0000
Message-ID: <22357.c523386115@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-523386115
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin would it be possible to give us a quick status update regarding this PR (also regarding my previous comment: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-519683341)?

My current interpretation:
- If the milestone change wasn't done by accident I'm assuming that this PR won't land in 19.09 anymore -> we'll have to maintain an end-of-life version without official security updates.
- The [Discourse post](https://discourse.nixos.org/t/nixos-19-09-feature-freeze/3707) and this PR still refer to OpenSSL 1.1 but this isn't an LTS version -> would it be possible to switch to 1.1.1 instead or would that require significantly more effort?

Is this PR still realistic (it is open for ~2.5 years now)? Could we possibly divide it into smaller PRs (e.g. updating the most essential/important packages first)? Would it help if this PR has more visibility (e.g. if we pin it on GitHub, mention it on Discourse, etc. -> maybe the community could help with testing and updating packages)? Or could some other approach work better (e.g. updating the OpenSSL version and pinging all maintainers of affected packages and packages that depend on an older OpenSSL version -> distributing this PR, e.g. like it was done here: https://github.com/NixOS/nixpkgs/pull/56265)?

In any case: Thanks for all of your effort, I really appreciate it! :) Of course this applies to anyone who worked on this PR!

(I hope this comment doesn't give the wrong impression. I'm glad that we have this PR, but I'm also a bit concerned as we're behind most other Linux distributions and this PR was now delayed multiple times while we desperately need it.)
