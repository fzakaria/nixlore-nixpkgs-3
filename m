From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Libabc: add new libabc package
Date: Sun, 22 Oct 2017 03:37:28 +0000
Message-ID: <30566.c338448854@nixpkgs.nixlore.dev>
In-Reply-To: <30566@nixpkgs.nixlore.dev>
References: <30566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30566#issuecomment-338448854
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice, thanks for the response.  Both you and @Mic92 have much more experience with Nixpkg maintenance, so I think it would be fine to go forward with @Mic92's version for the general support if neither of you have any significant concerns.  I agree about the build system, which is why I'm not eager to spend the time at the moment to resolve the static/shared issue... it may be better and easier for me to see if I can evolve my local use case to be able to use the shared library once I have some time to address it.

I figured there was some conflict on the original name.  My initial approach was intended to minimally conflict with any existing setup to avoid problems; I'm happy to defer to the two of you, I just don't have any additional bandwidth to work on the nixpkg for a couple of weeks.
