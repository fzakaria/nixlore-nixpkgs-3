From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubygems: 2.6.13 -> 2.7.6
Date: Tue, 03 Apr 2018 12:36:03 +0000
Message-ID: <35224.c378234313@nixpkgs.nixlore.dev>
In-Reply-To: <35224@nixpkgs.nixlore.dev>
References: <35224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35224#issuecomment-378234313
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh - actually - ignore my previous comment - it turns out it was just because I was *also* injecting `pkgs.bundler` back into my runtime environment, which is of course a version mismatch. If I simply omit that and remove `bundle exec` from my commands, it all seems to work.
