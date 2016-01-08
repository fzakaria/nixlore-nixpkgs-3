From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matplotlib: optionally install tests
Date: Fri, 08 Jan 2016 07:03:36 +0000
Message-ID: <12218.c169912997@nixpkgs.nixlore.dev>
In-Reply-To: <12218@nixpkgs.nixlore.dev>
References: <12218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12218#issuecomment-169912997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, by removing the tests in the patch phase the software cannot be tested. I don't think that is what we want, though I am not entirely sure how it is done with `packages` in `setup.cfg`.
