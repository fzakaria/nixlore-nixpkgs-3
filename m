From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: rewrite build
Date: Wed, 16 Mar 2016 10:51:02 +0000
Message-ID: <13950.c197258981@nixpkgs.nixlore.dev>
In-Reply-To: <13950@nixpkgs.nixlore.dev>
References: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950#issuecomment-197258981
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
I only opened the PR at the request of @vcunat . If it isn't what you want you can manually add the fixes from my changes. I detailed the necessary changes in a linked PR that will resolve the errors, because as it stands there are packaging errors that will cause the driver to segfault. These changes do not effect me, so they are what they are, take it or leave it.  Also the builder is longer because it is a generic builder for all versions, that also includes better tests for catching errors.

lol, in 2016 you still prefer gtk2 as the default, have fun with that
