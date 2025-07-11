From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (really) Package ibtool
Date: Fri, 11 Jul 2025 05:19:35 +0000
Message-ID: <39433.c3060587890@nixpkgs.nixlore.dev>
In-Reply-To: <39433@nixpkgs.nixlore.dev>
References: <39433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39433#issuecomment-3060587890
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's python, so should work anywhere. I've got no way to check that architecture though.

My fork is not really ready for open usage yet, and as far as I know there's no alternative coming even close to it. It's perfectly usable for specific projects if you verify all used elements are handled. For powerpc you also you'd need to worry about the compilation logic changing between versions - I've not tested it with upstream ibtool before 2023 for comparison.

So it will work with some limited things which are not using too much autolayout, but will not warn you when it does not.

I'd rather it wasn't packaged yet, because I won't be able to handle any requests for it for a while. Hopefully I'll come back to finish it later this year. (feel free to help)
