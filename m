From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gpsbabel: Fix build with qt59
Date: Sat, 10 Feb 2018 13:30:35 +0000
Message-ID: <33836.c364654079@nixpkgs.nixlore.dev>
In-Reply-To: <33836@nixpkgs.nixlore.dev>
References: <33836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33836#issuecomment-364654079
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee I have looked through the codebase a bit and noticed some fixes in upstream related to rounding issues (https://github.com/gpsbabel/gpsbabel/pull/146).

I think this may be related.
