From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: revamp the providers list
Date: Fri, 08 Sep 2017 14:22:20 +0000
Message-ID: <29097.c328116632@nixpkgs.nixlore.dev>
In-Reply-To: <29097@nixpkgs.nixlore.dev>
References: <29097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29097#issuecomment-328116632
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that kind of comment is exactly why I asked a review from you.

The premise was that it's easy to hit the github rate-limit, so I wanted a resumable way of doing things. Since I was generating separated files, that's where I came up with the importDirs method, which I think it quite nice (on a more general note) to avoid having to build and maintain indices unnecessarily.

That being said, I solved the issue later on by introducing the personal github token to the fetching method so I will revert to the old ways of doing this.
