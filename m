From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cide: 0.8.1 -> 0.9.0
Date: Sat, 27 Feb 2016 10:54:43 +0000
Message-ID: <13485.c189618176@nixpkgs.nixlore.dev>
In-Reply-To: <13485@nixpkgs.nixlore.dev>
References: <13485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13485#issuecomment-189618176
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building from your branch, I cannot use the resulting bin:
```
$ nix-env -f . -i cide
$ cide --version
/nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
    from /nix/store/p1smzl194057x5ixk5aymkal6cwmjq3j-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
    from /nix/store/q4jlk1p6q0pmsd31w6b6wyv9mh1f23pf-cide-0.9.0-gems/bin/cide:16:in `<main>'
```
This do not really look strictly cide related but ruby related. It is even stranger that you could build and use it fine… Any guess ?
