From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Wed, 30 Dec 2026 09:55:02 +0000
Message-ID: <608140.c8217095188@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8217095188
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also confused at your comment:
> 
> > Since Cargo 1.100, `cargo install` resolves against the `Cargo.lock` packaged
> > inside the crate, and `--locked` no longer disables that
> 
> Are you saying that `--locked` used to _disable_ resolving with the included lockfile?

Well TBH, I have used AI to solve this, but to my true human understanding, `--locked` used to disable resolving lockfiles other then the main `Cargo.lock` file.
