From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doing: init at 1.0.10pre
Date: Thu, 02 Aug 2018 13:23:24 +0000
Message-ID: <44034.c409924400@nixpkgs.nixlore.dev>
In-Reply-To: <44034@nixpkgs.nixlore.dev>
References: <44034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44034#issuecomment-409924400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44034&attempt_id=c62fde02-8db7-4d65-9616-80dc5f057fa1)

Attempted: doing

Partial log (click to expand)
```
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zrjs7xmbvh5hmsd2bizpify9dfrzq50j-ruby2.4.4-doing-1.0.10pre
patching script interpreter paths in /nix/store/zrjs7xmbvh5hmsd2bizpify9dfrzq50j-ruby2.4.4-doing-1.0.10pre
/nix/store/zrjs7xmbvh5hmsd2bizpify9dfrzq50j-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/lib/doing/wwid.rb: interpreter directive changed from "/usr/bin/ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
/nix/store/zrjs7xmbvh5hmsd2bizpify9dfrzq50j-ruby2.4.4-doing-1.0.10pre/lib/ruby/gems/2.4.0/gems/doing-1.0.10pre/bin/doing: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/syr8k8mhzi90nmqbz8jsnv0izihrfy6l-ruby-2.4.4/bin/ruby"
checking for references to /build in /nix/store/zrjs7xmbvh5hmsd2bizpify9dfrzq50j-ruby2.4.4-doing-1.0.10pre...
building '/nix/store/zxj5mw9cba4b06m03f10vgym9xhz1iby-doing-1.0.10pre.drv'...
created 31 symlinks in user environment
/nix/store/q17nsdw2g17yjqf0m8kw9sck08pbgipr-doing-1.0.10pre
```
