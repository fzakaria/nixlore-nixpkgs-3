From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.3 -> 2.6.1
Date: Tue, 07 May 2019 17:38:34 +0000
Message-ID: <54582.c490177888@nixpkgs.nixlore.dev>
In-Reply-To: <54582@nixpkgs.nixlore.dev>
References: <54582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54582#issuecomment-490177888
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After thinking about this, I think we should backport the fix to
RubyGems 3.0.3, and then make Ruby 2.6 the default Ruby.

Agreed. 
I will test again with the rubygems update, this and https://github.com/alyssais/nixpkgs/commit/06bd012af3576903b99e6d298f0947f097cf7401
