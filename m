From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Mon, 06 May 2019 16:35:06 +0000
Message-ID: <60365.c489686015@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365#issuecomment-489686015
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no objections, what is the hold-up? I will address the concern from @FRidh about letting one seeing all collisions in a follow-up PR, which will not be as simple as this one and will likely have some refactoring to the collision detection code to give better messages in general.
