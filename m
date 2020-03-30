From: "mbarak" <mbarak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package ruby-debug-ide
Date: Mon, 30 Mar 2020 20:18:42 +0000
Message-ID: <83779.c606225024@nixpkgs.nixlore.dev>
In-Reply-To: <83779@nixpkgs.nixlore.dev>
References: <83779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83779#issuecomment-606225024
X-GitHub-Login: mbarak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I added `debase` to the default set of gems I tried doing this in `pkgs/development/ruby-modules/gem-config/default.nix`

```
  ruby-debug-ide = attrs: {
    buildInputs = [ ruby.gems.debase ];
  };
```

That still didn't work...
