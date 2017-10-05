From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpi-client: 2.7.0 -> 3.1.0rc1
Date: Thu, 05 Oct 2017 19:03:53 +0000
Message-ID: <30082.c334561556@nixpkgs.nixlore.dev>
In-Reply-To: <30082@nixpkgs.nixlore.dev>
References: <30082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30082#issuecomment-334561556
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat how about having multiple build steps for all these things, like:
* sanity check (packages evaluate)
* meta check (meta evaluates)
* mass rebuild check (will build more than 100 packages)

When we see which test fails it would actually help the maintainers getting a quick overview about the state of the PR.
