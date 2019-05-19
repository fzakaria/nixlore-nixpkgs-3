From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 15:23:51 +0000
Message-ID: <61684.c493766300@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493766300
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a new commit. Please try again.

It feels very strange that we now include a seperately-versioned
RubyGems with Ruby, but with Bundler, you get the default version, and
can use the bundler package to get the "latest" version.

I'm inclined to say that we should distribute a rubygems package for the
latest version of RubyGems, and distribute stock RubyGems (with our
patches) with Ruby. I haven't thought much about the implications of
this, but it instintively feels right to me... Thoughts?
(cc @zimbatm @manveru)
