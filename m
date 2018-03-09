From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Fri, 09 Mar 2018 20:18:11 +0000
Message-ID: <36682.c371933818@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-371933818
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, SBCL is quite friendly to automated updates, after all, `meta.updateWalker=true;` was enough to make `update-walker` update the version in the rare cases when @tohl didn't submit a patch before I remembered to do updates…
