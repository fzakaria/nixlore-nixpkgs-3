From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch and bindings to ruby
Date: Sun, 22 Jul 2018 10:31:11 +0000
Message-ID: <43965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43965
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

How to get / use notmuch bindings to ruby? I want to use notmuch plugin in vim which requires ruby binding.

### Steps to reproduce
```
> nix-shell -p ruby notmuch
> ruby -e 'require "notmuch"'
/nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_require.rb:59:in `require': cannot load such file -- notmuch (LoadError)
        from /nix/store/f3svdpbdciz3c91nc8bj8qi0adc6p5zl-ruby-2.4.4/lib/ruby/site_ruby/2.4.0/rubygems/core_ext/kernel_require.rb:59:in `require'
        from -e:1:in `<main>'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.2, NixOS, 18.09.git.c51ac5e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(milan): `"nixos-17.03pre96925.1c50bdd"`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43965
