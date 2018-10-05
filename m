From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Fri, 05 Oct 2018 15:46:04 +0000
Message-ID: <47914.c427410711@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427410711
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could `fetchpatch` the commits from the upstream PR author's fork. But I'm not sure it's worth the effort. I would just temporarily disable tests  with `doCheck = false;` with a comment pointing to the upstream PR and a reminder to remove this on the next version bump.
