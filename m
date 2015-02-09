From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 16:20:46 +0000
Message-ID: <6166.c73537652@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73537652
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that keeping a long-lived fork working against a master that
breaks it all the time is a pretty painful job, and I'm getting sick of it
:) a few extra days isn't the end of the world, but it's frustrating to
have to wait when there are dependencies between the PRs.

On Monday, February 9, 2015, Peter Simons notifications@github.com wrote:

> @shlevy https://github.com/shlevy, I don't want to create my own
> private master branch. I realize it's possible, but I just don't want to. I
> want to follow the master branch we already have.
> 
> Also, please note that it's not true to say that I don't care about the
> efforts to bring a pure Darwin stdenv into Nixpkgs. I do care! I am
> completely in favor of the effort and I'll gladly contribute whatever I can
> to get it done. I don't agree, however, that merging stdenv changes
> directly to master -- without going through staging -- is in any way
> important for the Darwin effort. That is your interpretation, but I don't
> share it.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73537083.
