From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Sat, 13 Jun 2015 16:36:13 +0000
Message-ID: <8299.c111727619@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111727619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after all, I don't have any statistics on libraries' authors breaking APIs of existing soversions.

http://upstream-tracker.org looks nice for reviewing API and ABI differences; I sometimes check it before pushing non-maintenance updates (and ABI is what interests us in this case, IMO).
