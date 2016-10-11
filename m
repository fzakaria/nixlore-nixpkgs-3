From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Tue, 11 Oct 2016 22:47:54 +0000
Message-ID: <19402.c253070015@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253070015
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's still an issue with the ruby load paths.

```
$ result/bin/vagrant --help
/nix/store/1wmp1mbsxwlkyipjmyvw1lzca7wz4fhv-ruby-2.2.5/lib/ruby/site_ruby/2.2.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler (LoadError)
```
