From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gollum: init at 4.0.1
Date: Thu, 11 Feb 2016 18:55:32 +0000
Message-ID: <12942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12942
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP! Executing gives me:
```
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
    from /nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
    from /home/jakob/.nix-profile/bin/gollum:16:in `<main>'
```
I have absolutely no idea why.. @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12942
base-commit: fce433a6c04237d64037b48744e1cb6abf5cf8e7
