From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 07:19:04 +0000
Message-ID: <7681.c98605966@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98605966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why `propagatedBuildInputs` is considered a hack, and this PR seems even more hackish to me (without long thinking yet). Besides, we typically need corresponding libraries as well, which is easiest with `propagatedBuildInputs` again AFAIK. (It's probably too soon to discuss into which branch this PR might be merged.)
