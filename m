From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 18:19:21 +0000
Message-ID: <47519.c425665508@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#issuecomment-425665508
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That script seems like it would work but I'd rather not vendor that in as it's essentially the standard bundix workflow minus the "copy over Gemfile and Gemfile.lock".
I actually update vagrant versions by hand usually since I only maintain a few packages.
