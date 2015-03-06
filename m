From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc TODO: update to 2.21 or fix security
Date: Fri, 06 Mar 2015 14:03:27 +0000
Message-ID: <6578.c77562787@nixpkgs.nixlore.dev>
In-Reply-To: <6578@nixpkgs.nixlore.dev>
References: <6578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6578#issuecomment-77562787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: would you or someone e.g. kill the staging builds and force it evaluate with that glibc update I pushed three days ago? BTW, we're constantly getting evaluation timeouts on Hydra during the last few months - it seems a waste of resources to hit them a lot, and some branches tend to evaluate rarely (successfully).
