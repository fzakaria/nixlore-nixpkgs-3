From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgit: add support for default filters
Date: Mon, 10 Jun 2019 22:38:08 +0000
Message-ID: <58565.c500619957@nixpkgs.nixlore.dev>
In-Reply-To: <58565@nixpkgs.nixlore.dev>
References: <58565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58565#issuecomment-500619957
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not sure adding the nixos options is a good idea. It's just feels like the start of a lot of maintenance work: why not add more and more options (eventually all)? For example, I personally use "about-filter", "source-filter" and "commit-filter", but this change only adds options for the first two. I guess I prefer to manage this directly in the transparent configText option.
