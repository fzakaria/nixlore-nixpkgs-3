From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Mon, 24 Apr 2017 14:18:30 +0000
Message-ID: <9336.c296682753@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-296682753
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs, I think option (2) is the best solution. The code duplication is unfortunate, but I don't see any reasonable way around it. Would you mind pushing an updated version of this patch that fixes the merge conflicts? I'll be happy to merge the PR then.
