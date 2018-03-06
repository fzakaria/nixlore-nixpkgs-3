From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 02:31:36 +0000
Message-ID: <28029.c370640492@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-370640492
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I rebased, I undid the change to the ordering of hardening flags and user supplied flags. The last commit (7eea5bb7773cf28f892d79a88aa04571b5bb1696) changes things **such that user supplied flags override those from our hardening**. FWIW, I don't personally have strong feelings about this detail.

I think this is ready for (re)review at this point.
