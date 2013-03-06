From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recode-3.7-git
Date: Wed, 06 Mar 2013 08:45:41 +0000
Message-ID: <354.c14488426@nixpkgs.nixlore.dev>
In-Reply-To: <354@nixpkgs.nixlore.dev>
References: <354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354#issuecomment-14488426
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doCheck fails because the testsuite is unable to find `-lrecode`. 

I even made a token effort to add it to `-L ../` to `NIX_LDFLAGS`. I'll try some more.
