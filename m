From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading environment, `gist` command fails
Date: Tue, 23 Feb 2016 20:22:49 +0000
Message-ID: <13374.c187886782@nixpkgs.nixlore.dev>
In-Reply-To: <13374@nixpkgs.nixlore.dev>
References: <13374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13374#issuecomment-187886782
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixos-unstable plus a few local changes that shouldn't affect gist or anything ruby related.

`t` (twitter client) was broken too, but I just removed it since I wasn't using it.
```
$ gist --version

/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
        from /nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
        from /run/current-system/sw/bin/gist:16:in `<main>'

```
