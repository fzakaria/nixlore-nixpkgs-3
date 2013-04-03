From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recoll-1.18.1
Date: Wed, 03 Apr 2013 22:20:43 +0000
Message-ID: <439.c15869142@nixpkgs.nixlore.dev>
In-Reply-To: <439@nixpkgs.nixlore.dev>
References: <439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439#issuecomment-15869142
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh Bother. 

I should have closed this pull request. I wasn't happy with where this approach was going. 

Indexing/lookup works, and some of the filters work, but most don't. 

I reworked it into something better by pushing a lot of the filter hacking upstream: https://bitbucket.org/medoc/recoll/pull-request/2/use-autoconf-to-find-helper-programs-for .

I'll submit a new pull request when I'm happy with it. 

--Jack 

P.S. what is the best way to get ahold of iconv?
