From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-fame: init at 2.5.2
Date: Wed, 05 Jul 2017 12:05:29 +0000
Message-ID: <27145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27145
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If some ruby boffin could help with this that would be super. At the moment the
git-fame binary doesn't end up in `/bin`. calling
`/nix/store/jxq90d7jlfj1d457lkasmi03g9l0vykh-ruby2.3.3-git_fame-2017-01-14/lib/ruby/gems/2.3.0/bundler/gems/git-fame-rb-64748dfb18b0/bin/git-fame`
works however.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27145
base-commit: f46f98ad31e60d512732fb56c3230ab916a9f64b
