From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.0.2 -> 2.0.2, 2.3.0, 2.4.0, + mklSupport
Date: Sat, 07 Sep 2019 21:19:01 +0000
Message-ID: <54846.c529147620@nixpkgs.nixlore.dev>
In-Reply-To: <54846@nixpkgs.nixlore.dev>
References: <54846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54846#issuecomment-529147620
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'll close this now. Hopefully, the `DMAGMA_WITH_MKL=true` cmake flag is implicitly set when an MKLROOT is set.
