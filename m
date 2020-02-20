From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] nixos/release-combined; migrate constituents list to strings
Date: Thu, 20 Feb 2020 11:09:45 +0000
Message-ID: <80454.c588966363@nixpkgs.nixlore.dev>
In-Reply-To: <80454@nixpkgs.nixlore.dev>
References: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454#issuecomment-588966363
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no objections.

The 19.09 jobset has been unable to evaluate for almost a week; I'm not sure why, perhaps this is "the error"?
> error: unexpected EOF reading a line

Perhaps it is some kind of resource exhaustion and merging this will fix that :woman_shrugging:
