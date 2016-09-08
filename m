From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: make libxml2 (XAR support) optional
Date: Thu, 08 Sep 2016 16:59:33 +0000
Message-ID: <17834.c245665365@nixpkgs.nixlore.dev>
In-Reply-To: <17834@nixpkgs.nixlore.dev>
References: <17834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17834#issuecomment-245665365
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have some local overrides that let me avoid it entirely in my system closure.

I end up recompiling most packages locally,  so I prefer to have more basic features enabled by default and opt-in to extra/less-commonly-used features via overrides, but I  understand the desire to just use binary caches and avoid having to recompile. In this case I think XAR is such a niche format that making it opt-in is OK; I haven't seen any breakage so far.
