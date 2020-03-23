From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundix does not work: "Could not find 'bundler'"
Date: Mon, 23 Mar 2020 03:44:50 +0000
Message-ID: <68089.c602369288@nixpkgs.nixlore.dev>
In-Reply-To: <68089@nixpkgs.nixlore.dev>
References: <68089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68089#issuecomment-602369288
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me that bundler2 now comes with ruby.

```
bash-3.2$ which bundler
/nix/store/axmaq9if5bmffibr0lng7hkhn1hxqvl9-ruby-2.6.5/bin/bundler
bash-3.2$ bundler --version
Bundler version 2.1.4
```
