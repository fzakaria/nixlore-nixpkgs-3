From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.3 -> 2.6.1
Date: Tue, 29 Jan 2019 12:37:50 +0000
Message-ID: <54582.c458524618@nixpkgs.nixlore.dev>
In-Reply-To: <54582@nixpkgs.nixlore.dev>
References: <54582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54582#issuecomment-458524618
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rubygems/rubygems/issues/2587 affects us also – (some?) gems don't seem to build using our `buildRubyGem` stuff because of a regression in RubyGems. It's been fixed in master, but we probably want to wait for a Ruby release that includes a RubyGems release with the fix.
