From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 15 Sep 2017 10:42:06 +0000
Message-ID: <27319.c329747315@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-329747315
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very reluctant to merge this because a) it makes a pretty non-trivial change to a core function; b) changes to `makeOverridable` may have a significant performance / memory impact; c) I have no idea what it does or why; d) I don't have time to review it at the moment. Sorry about that.
