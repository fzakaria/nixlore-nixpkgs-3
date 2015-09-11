From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update argyllcms
Date: Fri, 11 Sep 2015 12:18:00 +0000
Message-ID: <9691.c139531442@nixpkgs.nixlore.dev>
In-Reply-To: <9691@nixpkgs.nixlore.dev>
References: <9691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9691#issuecomment-139531442
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't know about `curlOpts` that should fix the downloading issue.

What about not having guarantees of the sources not to be removed? I think nixos hosts the sources in hydra once the package builds, right? If that is the case that should also be fine(ish).

I'll try and see if 1.8.2 still builds cleanly and bump the PR if that is the case then.
