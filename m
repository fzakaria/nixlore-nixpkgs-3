From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Pleasant ruby
Date: Sun, 09 Nov 2014 20:59:53 +0000
Message-ID: <4677.c62319389@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677#issuecomment-62319389
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've modified @aflatter's Bundix to support relative paths, and now I have the Bundix fork building using Bundix :). Support for public and private git repositories should be easy to add later, but I'm mostly focused on building gems from the central RubyGems server and from local source. Now that I have those two, I want to make sure I haven't broken anything and then get this merged in soon.
