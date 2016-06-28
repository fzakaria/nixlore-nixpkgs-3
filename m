From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Tue, 28 Jun 2016 14:33:01 +0000
Message-ID: <16563.c229067591@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-229067591
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't figure out why Nox keeps getting built… AFAICT it should be
available in the binary caches.

On Tue, Jun 28, 2016 at 1:22 AM Wout Mertens notifications@github.com
wrote:

> What surprises me is that in
> https://travis-ci.org/NixOS/nixpkgs/builds/140654568 the Darwin build
> worked fine, but in the subsequent ones it always fails, due to
> payload['title'] apparently not having that key. Any idea what could be
> going on?
> 
> @madjar https://github.com/madjar can you review this too?
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-228959116, or mute
> the thread
> https://github.com/notifications/unsubscribe/AABKXApfIQHeU6UIYi4QlsV4xfol1NV_ks5qQL2ggaJpZM4I_h7l
> .
