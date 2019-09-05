From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 4.16.1 -> 5.0.45
Date: Thu, 05 Sep 2019 06:36:13 +0000
Message-ID: <68122.c528220785@nixpkgs.nixlore.dev>
In-Reply-To: <68122@nixpkgs.nixlore.dev>
References: <68122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68122#issuecomment-528220785
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when starting the console i get
```
[nix-shell:~/.cache/nix-review/pr-68122]$ msfconsole 
Following files may not be writable, so sudo is needed:
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/bin
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/bin
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/build_info
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/build_info/nokogiri-1.10.4.info
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/build_info/pg-0.21.0.info
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/build_info/sqlite3-1.4.1.info
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/bundler
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/cache
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/doc
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/extensions
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/gems
  /nix/store/mh65c6a2ghk8f29h87cz78gdpaiipw44-metasploit-bundler-env/lib/ruby/gems/2.5.0/specifications
```

i tried `ssh_login` aux module and that worked without any issues.
