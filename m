From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 20:22:22 +0000
Message-ID: <607686.c8198736530@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8198736530
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229202222.RdD_QDo-kxlXNXfnicGLjEj6k77BCFfMinnAQD6zm20@z>

> Did `dontUseCargoParallelTests=true` not fix it? I don't see it in the diff and I don't have equipment to test it right now. I think that the suggestion of a race condition could make sense considering it works under a different configuration environment.

this wasn't added, I'll try that in a while
