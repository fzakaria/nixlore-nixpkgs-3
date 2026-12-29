From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_10.hipblas: enable __structuredAttrs and strictDeps
Date: Tue, 29 Dec 2026 22:01:33 +0000
Message-ID: <609130.r6552032908@nixpkgs.nixlore.dev>
In-Reply-To: <609130@nixpkgs.nixlore.dev>
References: <609130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609130#pullrequestreview-6552032908
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff looks good, thanks for the cleanup.

If someone can try if this still builds with this change before merging, that would be appreciated.

If you plan to do such mechanical updates on more of the rocm packages, I’d prefer a single, larger PR.
With the large number of packages it otherwise becomes hard to keep track of what is being worked on and in which state things are.

cc @anund (for this and #609129)

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
