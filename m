From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: update to latest version
Date: Tue, 22 Oct 2013 18:59:00 +0000
Message-ID: <1071.c26831415@nixpkgs.nixlore.dev>
In-Reply-To: <1071@nixpkgs.nixlore.dev>
References: <1071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1071#issuecomment-26831415
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds but fails to run:
```
$ ./result/bin/sup
/nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in `require': cannot load such file -- curses (LoadError)
        from /nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in `require'
        from /nix/store/5g9a4dxcxd8hb10yh589by39kkpwx5a9-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/lib/sup.rb:10:in `<top (required)>'
        from /nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in `require'
        from /nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in `require'
        from /nix/store/5g9a4dxcxd8hb10yh589by39kkpwx5a9-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/lib/ruby/gems/1.9/gems/sup-999/bin/sup:19:in `<top (required)>'
        from /nix/store/5g9a4dxcxd8hb10yh589by39kkpwx5a9-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/bin/.sup-wrapped:19:in `load'
        from /nix/store/5g9a4dxcxd8hb10yh589by39kkpwx5a9-sup-f27661b1656ae1f0d28fd89595b5a16f268d8d3d/bin/.sup-wrapped:19:in `<main>'
```
