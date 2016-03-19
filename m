From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: use Gem.use_paths to load gems
Date: Sat, 19 Mar 2016 22:41:54 +0000
Message-ID: <13975.c198802024@nixpkgs.nixlore.dev>
In-Reply-To: <13975@nixpkgs.nixlore.dev>
References: <13975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13975#issuecomment-198802024
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there is one caveat with this implementation. `bundle` doesn't work anymore for me because I can't set a GEM_HOME for it anymore (I like to install my gems under the project's folder)
