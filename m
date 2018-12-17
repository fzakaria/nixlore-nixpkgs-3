From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 23:11:26 +0000
Message-ID: <52424.c448034142@nixpkgs.nixlore.dev>
In-Reply-To: <52424@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#issuecomment-448034142
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!  I think I fixed everything mentioned.  I was also required to add two `name = `s for the patches that now have a `&` in their URLs.

I also noticed that the man page wasn't being installed, so I fixed that as well.
