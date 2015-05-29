From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update to newer libtoxcore and uTox
Date: Fri, 29 May 2015 23:44:36 +0000
Message-ID: <7922.c106960592@nixpkgs.nixlore.dev>
In-Reply-To: <7922@nixpkgs.nixlore.dev>
References: <7922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7922#issuecomment-106960592
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should wait until this bug is fixed: https://github.com/jin-eld/tox-prpl/issues/54

Otherwise we would have to maintain two libtoxcore versions because tox-prpl doesn't work with latest master.
