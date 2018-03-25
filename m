From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert restrictive validation behavior for DM/WM defaults in the X module
Date: Sun, 25 Mar 2018 11:59:27 +0000
Message-ID: <37276.c375964989@nixpkgs.nixlore.dev>
In-Reply-To: <37276@nixpkgs.nixlore.dev>
References: <37276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37276#issuecomment-375964989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been following this lately, _so I can't really have a strong opinion_.  I was (and am) a "proponent" of the high-level intention &ndash; to avoid users not having any WM or DM unless they really know they don't want it.  There surely are multiple approaches how to reduce the risk, e.g. good comments in the generated initial config can cover part of that.
