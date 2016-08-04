From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update google-chrome versions
Date: Thu, 04 Aug 2016 18:10:01 +0000
Message-ID: <17500.c237635802@nixpkgs.nixlore.dev>
In-Reply-To: <17500@nixpkgs.nixlore.dev>
References: <17500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17500#issuecomment-237635802
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting:  It looks like google-chrome-beta and google-chrome-dev derivations are still broken, because the override to change the channel name isn't having the right effect.
