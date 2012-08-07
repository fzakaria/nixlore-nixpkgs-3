From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where are the python manpages?
Date: Tue, 07 Aug 2012 16:58:27 +0000
Message-ID: <68.c7559683@nixpkgs.nixlore.dev>
In-Reply-To: <68@nixpkgs.nixlore.dev>
References: <68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68#issuecomment-7559683
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The confusing part is 2.7.1 instead of 2.7.3. At least the version should be correct. Further python2.7 should be enough, that's also how the executable is called. And two python within one profile collide already because of bin/python. I think there should also be a manpage called just python and priorities are the way to handle collisions.
