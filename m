From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.5 -> 1.7.0
Date: Tue, 07 May 2019 12:58:52 +0000
Message-ID: <59440.c490068626@nixpkgs.nixlore.dev>
In-Reply-To: <59440@nixpkgs.nixlore.dev>
References: <59440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59440#issuecomment-490068626
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By reviewing #60798 I also found:
> Subversion 1.12.0 and older cannot be built out of the box with APR-1.7.0. We expect to fix this problem in Subversion 1.12.1. This problem affects the Subversion 1.10 and Subversion 1.11 release series as well.
(from https://subversion.apache.org/docs/release-notes/1.12.html )

So this would break older Subversion
