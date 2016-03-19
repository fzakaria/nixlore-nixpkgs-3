From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: use Gem.use_paths to load gems
Date: Sat, 19 Mar 2016 20:14:56 +0000
Message-ID: <13975.c198778686@nixpkgs.nixlore.dev>
In-Reply-To: <13975@nixpkgs.nixlore.dev>
References: <13975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13975#issuecomment-198778686
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @aespinosa. It's wonderful that this not only corrects the behavior, but also makes this much more concise. We should probably also do something similar for stuff in `bundlerEnv`.
