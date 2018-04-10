From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compass is missing ruby dependency
Date: Tue, 10 Apr 2018 15:13:10 +0000
Message-ID: <38688.c380137519@nixpkgs.nixlore.dev>
In-Reply-To: <38688@nixpkgs.nixlore.dev>
References: <38688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38688#issuecomment-380137519
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? For me it pulls in Ruby:
```
$ cat $(nix-build '<nixpkgs>' -A compass)/bin/compass | head -n1
#!/nix/store/cb3v34in3h9ay5bbs48n6dd3zwxm9l5q-ruby-2.4.3/bin/ruby
```
