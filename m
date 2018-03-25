From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user/group assertion to not exceed the 32/16 character limit
Date: Sun, 25 Mar 2018 21:19:35 +0000
Message-ID: <36556.r106743926@nixpkgs.nixlore.dev>
In-Reply-To: <36556@nixpkgs.nixlore.dev>
References: <36556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36556#pullrequestreview-106743926
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+1 to this, but `builtins.` is unnecessary, the stringLength function from builtins gets reexported with lib, so it's in scope already.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
