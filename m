From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for passExtensions packages?
Date: Tue, 05 Mar 2019 09:08:12 +0000
Message-ID: <56850.c469599502@nixpkgs.nixlore.dev>
In-Reply-To: <56850@nixpkgs.nixlore.dev>
References: <56850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56850#issuecomment-469599502
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I realized even my packaged extension has a man page installed, it's not linked to current system's man directory. Do we have a documentation about that? I can scan the extensions and include if documentation is available:

```
~> find /nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/   
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store/extensions
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store/extensions/genphrase-resources
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store/extensions/genphrase-resources/_phrase.py
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store/extensions/genphrase-resources/eff_large_wordlist.txt
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/lib/password-store/extensions/genphrase.bash
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/share
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/share/man
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/share/man/man1
/nix/store/nmbfax24yjw97mqh0rrqw1zqphhcc24p-pass-genphrase-0.1/share/man/man1/pass-genphrase.1.gz

```
