From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_10.hipsparse: cleanup cmake flags
Date: Tue, 29 Dec 2026 21:58:13 +0000
Message-ID: <609129.r6551995598@nixpkgs.nixlore.dev>
In-Reply-To: <609129@nixpkgs.nixlore.dev>
References: <609129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609129#pullrequestreview-6551995598
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for the cleanup.

If you plan to do such mechanical updates on more of the rocm packages, I’d prefer a single, larger PR.
With the large number of packages it otherwise becomes hard to keep track of what is being worked on and in which state things are.

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
