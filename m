From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theano: init at 0.8.1
Date: Mon, 25 Apr 2016 16:40:51 +0000
Message-ID: <14605.c214434207@nixpkgs.nixlore.dev>
In-Reply-To: <14605@nixpkgs.nixlore.dev>
References: <14605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14605#issuecomment-214434207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin I was wrong there. It is supposed to be a propagatedBuildInput because blas is needed during runtime because it is a shared library. I imagined for a moment they would statically compile it.

This looks good to me. Thanks.
