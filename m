From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sat, 29 Jul 2017 12:10:06 +0000
Message-ID: <27209.c318826868@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-318826868
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 
Most branches are stall, so just consider shares.
- staging: 6000 (0.13% out of 4488072 shares)
- pr-27209: 50000 (1.11% out of 4488072 shares)

Staging is evaluated only once per day. Yes, you trigger this one just for now, but yesterday or the day before there was another one. For several reasons staging has been stuck for a month. Right now it seems to be in a good state again but its not advancing when other jobs are taking the build capacity.

edit: also, trunk has only 1500 shares. With 50000 shares 8 out of 9 ~~jobs~~ shares are for the pr-27209 jobset.
