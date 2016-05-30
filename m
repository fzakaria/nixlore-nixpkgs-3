From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Mon, 30 May 2016 08:37:16 +0000
Message-ID: <15046.c222442243@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-222442243
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's a cmake problem, wouldn't it be better to fix cmake? Propagated build inputs are not a good idea in general...
