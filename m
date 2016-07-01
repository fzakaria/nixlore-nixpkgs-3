From: "aklt" <aklt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxinator and bundler fail
Date: Fri, 01 Jul 2016 14:47:40 +0000
Message-ID: <16648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16648
X-GitHub-Login: aklt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have installed tmuxinator by adding it to /etc/nixos/configuration.nix
I have also added bundler to configuration.nix

Attempting to run it gives me:
```
# tmuxinator 
/nix/store/n5gqlhs1nmadxkbibv42wnxq3m7f404k-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems.rb:241:in `bin_path': can't find gem bundler (>= 0) (Gem::GemNotFoundException)
    from /run/current-system/sw/bin/bundle:14:in `<main>'
```
### Steps to reproduce

As mentioned above
## Technical details
- System: (NixOS: `16.03.973.8bf31d7 (Emu)`)
- Nix version: (`nix-env (Nix) 1.11.2`)
- Nixpkgs version: (`16.03.973.8bf31d7`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16648
