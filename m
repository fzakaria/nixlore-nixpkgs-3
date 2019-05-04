From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.3 -> 2.6.1
Date: Sat, 04 May 2019 12:10:55 +0000
Message-ID: <54582.c489321440@nixpkgs.nixlore.dev>
In-Reply-To: <54582@nixpkgs.nixlore.dev>
References: <54582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54582#issuecomment-489321440
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using this but saw the problem with redis-rack from #60676 again. I manually cherry-picked the rubygems update from staging and this.
If it doesn't affect any existing packages this shouldn't prevent you from merging this, but I suspect the problem with https://github.com/rubygems/rubygems/issues/2587 is still present.
