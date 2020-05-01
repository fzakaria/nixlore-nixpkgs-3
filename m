From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] emacs: improve setup hook
Date: Fri, 01 May 2020 22:43:58 +0000
Message-ID: <86491.c622597935@nixpkgs.nixlore.dev>
In-Reply-To: <86491@nixpkgs.nixlore.dev>
References: <86491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86491#issuecomment-622597935
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused, have you found a problem with `EMACSLOADPATH` in master? I tried to fix the problem with duplicate entries in `EMACSLOADPATH` and what I came up with has been in master for a while and in release-20.03 since #86344 got merged.
