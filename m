From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: 20180313 -> 20180508
Date: Sat, 19 May 2018 14:57:24 +0000
Message-ID: <40613.c390410522@nixpkgs.nixlore.dev>
In-Reply-To: <40613@nixpkgs.nixlore.dev>
References: <40613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40613#issuecomment-390410522
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, after some investigation to rule out nixpkgs-specific issues. 
FWIW, Gentoo currently uses `iasl` 20171215, Arch and Ubuntu have 20180105.
Maybe we should stick to our current version for now. What's the benefit of being bleeding edge here?
