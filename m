From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Sat, 13 Sep 2014 17:42:36 +0000
Message-ID: <4065.c55501168@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-55501168
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be much easier for others to review this patch if it come with a more detailed description of the changes in the commit message. In particular, it's important to describe how usage of the wrapper and `ghcWithPackages` differs in the new version compared to the earlier one, i.e. what new features were added and what kind of use-case might now be broken that used to work earlier, etc. It's really hard to figure out that kind of information just by looking at the diff.
