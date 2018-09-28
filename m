From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Fri, 28 Sep 2018 11:13:34 +0000
Message-ID: <47411.c425403439@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-425403439
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the issue exactly? It should handle that case appropriately.

> On Sep 27, 2018, at 10:50 PM, adisbladis <notifications@github.com> wrote:
>
> It seems to me that small packages might be a problem if there are too many, but it may not be a problem in practice. If it is, there may be another heuristic to cluster the small ones in a clever way.
> Well, that's just me speculating.
>
> I did run into this issue building images based on nodejs with ~800 packages in one image.
> I'm thinking that this PR is a good general approach to the problem but we may need to take a different approach in some pathological cases.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
