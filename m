From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 27 Jan 2020 23:31:57 +0000
Message-ID: <78640.c579006731@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-579006731
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's be very cautious about this kind of change.

 1. We don't want to create a false sense of security.
 2. This will have a lasting impact on the ecosystem, for better or for worse.

I find the fact that this PR comes virtually without documentation concerning. I know it's on the TODO list, but I think it should be done first. The documentation should expose every flaw in this _partial_ security solution.
