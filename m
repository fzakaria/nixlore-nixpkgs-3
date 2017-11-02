From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazzy: init at 0.9.0
Date: Thu, 02 Nov 2017 13:18:16 +0000
Message-ID: <31073.c341417830@nixpkgs.nixlore.dev>
In-Reply-To: <31073@nixpkgs.nixlore.dev>
References: <31073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31073#issuecomment-341417830
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm probably not passing the right parameters, but if I run jazzy without any arguments, I get some not executable errors:
```
sam at sarov in ~/nixpkgs/master (master)
$ /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/bin/jazzy
/nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/sourcekitten: /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/sourcekitten: cannot execute binary file
/nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/lib/jazzy/executable.rb:36:in `execute_command': /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/sourcekitten ["doc", "--"] (RuntimeError)

/nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/sourcekitten: /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/sourcekitten: cannot execute binary file
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/lib/jazzy/sourcekitten.rb:221:in `run_sourcekitten'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/lib/jazzy/doc_builder.rb:66:in `block in build'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/lib/jazzy/doc_builder.rb:64:in `chdir'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/lib/jazzy/doc_builder.rb:64:in `build'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/lib/ruby/gems/2.3.0/gems/jazzy-0.9.0/bin/jazzy:15:in `<top (required)>'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/bin/jazzy:18:in `load'
	from /nix/store/c5wbnaqrn1h0cgjbqycckj38aq50piaf-jazzy-0.9.0/bin/jazzy:18:in `<main>'
```
