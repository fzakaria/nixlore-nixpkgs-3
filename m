From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Sat, 09 May 2015 11:01:03 +0000
Message-ID: <7681.c100465561@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-100465561
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging this I'd like to see a better understanding of the consequences of this. I mean, it's ok for me, but are we forgetting any use case? It's easy from our view point, but are we cutting any possible other users use case in the future? I'd invite to think more about any possible problems that we're overseeing.

Are there any use cases where headers shall not be absolute paths?
