From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll doesn't seem to work
Date: Wed, 09 Dec 2015 02:27:01 +0000
Message-ID: <11564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11564
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My channel is pointing at `nixos-16.03pre73106.b1dca6c`.
```
$ nix-shell -p jekyll

[nix-shell:~]$ jekyll
/nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/execjs-2.5.2/lib/execjs/runtimes.rb:48:in `autodetect': Could not find a JavaScript runtime. See https://github.com/rails/execjs for a list of available runtimes. (ExecJS::RuntimeUnavailable)
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/execjs-2.5.2/lib/execjs.rb:5:in `<module:ExecJS>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/execjs-2.5.2/lib/execjs.rb:4:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/coffee-script-2.4.1/lib/coffee_script.rb:1:in `require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/coffee-script-2.4.1/lib/coffee_script.rb:1:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/coffee-script-2.4.1/lib/coffee-script.rb:1:in `require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/coffee-script-2.4.1/lib/coffee-script.rb:1:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-coffeescript-1.0.1/lib/jekyll-coffeescript.rb:2:in `require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-coffeescript-1.0.1/lib/jekyll-coffeescript.rb:2:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/lib/jekyll/deprecator.rb:46:in `require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/lib/jekyll/deprecator.rb:46:in `block in gracefully_require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/lib/jekyll/deprecator.rb:44:in `each'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/lib/jekyll/deprecator.rb:44:in `gracefully_require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/lib/jekyll.rb:166:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/bin/jekyll:6:in `require'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/lib/ruby/gems/2.1.6/gems/jekyll-2.5.3/bin/jekyll:6:in `<top (required)>'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/bin/jekyll:21:in `load'
    from /nix/store/ymbp77pi88prxd1q43i9r3cmd3fcf0xi-jekyll-2.5.3/bin/jekyll:21:in `<main>'
```
cc @pesterhazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11564
