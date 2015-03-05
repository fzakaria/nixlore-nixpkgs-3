From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Thu, 05 Mar 2015 20:31:25 +0000
Message-ID: <6580.c77445452@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-77445452
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I'm still running into with the bundix approach is that it seems like it is not possible to install more than one bundix-created ruby package into an environment, because the Gemfile/Gemfile.lock files from the two of them conflict.

rubyLibs made it very cumbersome to maintain ruby-based nix packages in a tree outside of nixpkgs, but it was at least possible to do so.
