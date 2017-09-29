From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow cannot find libcusolver.so.8.0
Date: Fri, 29 Sep 2017 09:31:13 +0000
Message-ID: <29798.c333079268@nixpkgs.nixlore.dev>
In-Reply-To: <29798@nixpkgs.nixlore.dev>
References: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798#issuecomment-333079268
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the absence of further information i propose to revert the offending commit:
https://github.com/NixOS/nixpkgs/pull/29920
