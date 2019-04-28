From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Changelog meta entry
Date: Sun, 28 Apr 2019 17:23:42 +0000
Message-ID: <60371.c487399155@nixpkgs.nixlore.dev>
In-Reply-To: <60371@nixpkgs.nixlore.dev>
References: <60371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60371#issuecomment-487399155
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Hm, a good question: should we allow null for lack of changelog, or should it be empty list, or just a comment?

I guess an empty string (or empty list) would be expected when no `changelog` is given.
Similarly to not setting any homepage or any description.
