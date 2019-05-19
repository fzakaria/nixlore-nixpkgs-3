From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 22:59:50 +0000
Message-ID: <61684.c493799424@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493799424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm have prepared a couple tests to see how the behaviour compares, it is descriptive of the situation, and not necessarily prescriptive; meaning that you do what you feel is right with the data.

Thanks very much for these. They've been very helpful.

An observation: Ruby 2.3 in 18.09 includes a `bundler' executable. In
19.03 it does not.
