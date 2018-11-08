From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 08 Nov 2018 18:42:35 +0000
Message-ID: <41261.c437110544@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-437110544
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto did I miss something, or should the `mn` binary not be part of the packages `$out`?
```
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/bin
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/bin/mnexec
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/share
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/share/man
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/share/man/man1
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/share/man/man1/mn.1.gz
/nix/store/jnb6wc05acxwlacv8fbc92mb8pdgdnil-mininet-2.3.0d4/share/man/man1/mnexec.1.gz
```
