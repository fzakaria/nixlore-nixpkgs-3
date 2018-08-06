From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Mon, 06 Aug 2018 16:18:31 +0000
Message-ID: <44516.c410764649@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-410764649
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry. I might has improperly tested that. (Worse, I have some dejavu as if I made the same mistake before.)

In a post`-strictDeps` world, it would actually make sense to make `propagatedBuildInputs`do that, but there's nothing wrong with the symlink thing so let's just do that.
