From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Wed, 22 Feb 2017 10:02:28 +0000
Message-ID: <20726.c281623769@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-281623769
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, merged and built -> segmentation fault -> reverted and built  -> works again -> merged again to get the dump, but now it's working.

I think the change messed with something internal to Steam, as it's working (with the PR merged) now. I will update you if things change.
