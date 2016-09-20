From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 13:12:18 +0000
Message-ID: <18784.c248297054@nixpkgs.nixlore.dev>
In-Reply-To: <18784@nixpkgs.nixlore.dev>
References: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784#issuecomment-248297054
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, I'm using direnv to set the GEM_HOME (that's what `layout ruby` does). I think the issue is that rubygems should default using `$HOME/.ruby` as the default GEM_HOME and it's not doing that for some reason.
