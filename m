From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add checkConfig
Date: Tue, 19 Nov 2019 08:49:35 +0000
Message-ID: <73534.r318864864@nixpkgs.nixlore.dev>
In-Reply-To: <73534@nixpkgs.nixlore.dev>
References: <73534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73534#pullrequestreview-318864864
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Pro: Disabling validation is a necessary evil at times. The "password file is not visible at CI time" is such an example. I get the impression there's a missing abstraction with NixOS for user-configurable validation, but for the moment an all-or-nothing approach is fine.

Con: It's another option, and thus a maintenance burden.

Reviewed-by: tomfitzhenry <tomfitzhenry@users.noreply.github.com>
